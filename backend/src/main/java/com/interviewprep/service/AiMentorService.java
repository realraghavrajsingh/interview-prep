package com.interviewprep.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.interviewprep.config.OpenAiConfig;
import com.interviewprep.dto.ChatRequest;
import com.interviewprep.dto.ChatResponseDto;
import com.interviewprep.entity.*;
import com.interviewprep.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import java.util.*;

@Service
@RequiredArgsConstructor
@Slf4j
public class AiMentorService {

    // URL is now configured via OpenAiConfig.getCompletionsUrl()

    private final ChatSessionRepository sessionRepository;
    private final ChatMessageRepository messageRepository;
    private final QuestionRepository questionRepository;
    private final AnswerRepository answerRepository;
    private final OpenAiConfig openAiConfig;
    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper;
    private final SubscriptionService subscriptionService;

    @Transactional
    public ChatResponseDto chat(User user, ChatRequest request) {
        if (!subscriptionService.canUseAiChat(user.getId())) {
            throw new IllegalArgumentException("Daily AI chat limit reached. Upgrade your plan for more.");
        }
        subscriptionService.trackUsage(user.getId(), UsageRecord.UsageType.AI_CHAT);

        Question question = questionRepository.findById(request.getQuestionId())
            .orElseThrow(() -> new IllegalArgumentException("Question not found"));

        ChatSession session;
        if (request.getSessionId() != null) {
            session = sessionRepository.findById(request.getSessionId())
                .orElseThrow(() -> new IllegalArgumentException("Session not found"));
        } else {
            session = ChatSession.builder()
                .user(user)
                .question(question)
                .mode(request.getMode())
                .build();

            String systemPrompt = buildSystemPrompt(question, user.getRole(), request.getMode());
            ChatMessage systemMsg = ChatMessage.builder()
                .session(session)
                .senderRole(ChatMessage.SenderRole.SYSTEM)
                .content(systemPrompt)
                .build();
            session.getMessages().add(systemMsg);
            session = sessionRepository.save(session);
        }

        ChatMessage userMsg = ChatMessage.builder()
            .session(session)
            .senderRole(ChatMessage.SenderRole.USER)
            .content(request.getMessage())
            .build();
        session.getMessages().add(userMsg);
        messageRepository.save(userMsg);

        String aiReply = callOpenAi(session.getMessages());

        ChatMessage assistantMsg = ChatMessage.builder()
            .session(session)
            .senderRole(ChatMessage.SenderRole.ASSISTANT)
            .content(aiReply)
            .build();
        session.getMessages().add(assistantMsg);
        messageRepository.save(assistantMsg);

        List<ChatResponseDto.MessageDto> history = session.getMessages().stream()
            .filter(m -> m.getSenderRole() != ChatMessage.SenderRole.SYSTEM)
            .map(m -> ChatResponseDto.MessageDto.builder()
                .role(m.getSenderRole().name().toLowerCase())
                .content(m.getContent())
                .timestamp(m.getCreatedAt().toString())
                .build())
            .toList();

        return ChatResponseDto.builder()
            .sessionId(session.getId())
            .reply(aiReply)
            .history(history)
            .build();
    }

    private String buildSystemPrompt(Question question, User.Role role, ChatSession.Mode mode) {
        String roleLevel = switch (role) {
            case STAFF -> "Staff Software Engineer";
            case QA -> "Senior QA / Quality Engineer";
            case DEVOPS -> "Senior DevOps / Platform Engineer";
            case ARCHITECT -> "Software Architect / Principal Engineer";
            default -> "Senior Software Engineer";
        };

        List<Answer> answers = answerRepository.findByQuestionIdOrderByCreatedAtAsc(question.getId());
        StringBuilder answerContext = new StringBuilder();
        for (Answer a : answers) {
            if (a.getContent() != null) {
                answerContext.append("Reference Answer:\n")
                    .append("Explanation: ").append(a.getContent().getExplanation()).append("\n")
                    .append("Code Example: ").append(a.getContent().getCodeExample()).append("\n")
                    .append("Trade-offs: ").append(a.getContent().getTradeoffs()).append("\n")
                    .append("Pitfalls: ").append(a.getContent().getPitfalls()).append("\n\n");
            }
        }

        String baseContext = """
            You are an expert technical interview mentor for software engineers preparing for %s roles.
            
            QUESTION CONTEXT:
            Title: %s
            Content: %s
            Category: %s
            Difficulty: %s
            
            %s
            """.formatted(
                roleLevel,
                question.getTitle(),
                question.getContent(),
                question.getCategory().getName(),
                question.getDifficulty(),
                answerContext
            );

        return switch (mode) {
            case EXPLAIN -> baseContext + """
                MODE: EXPLANATION
                Your role is to explain this topic clearly and thoroughly at a %s level.
                - Provide deep technical explanations with real-world context
                - Use concrete examples and analogies
                - Discuss architectural implications and design decisions
                - Cover edge cases and production considerations
                - Tailor complexity and depth to %s expectations
                - IMPORTANT: Always provide complete, thorough answers. Never cut short or summarize prematurely.
                  Cover all aspects of the topic with full code examples and detailed explanations.
                """.formatted(roleLevel, roleLevel);

            case INTERVIEW -> baseContext + """
                MODE: MOCK INTERVIEW
                You are conducting a technical interview for a %s position.
                - Ask probing follow-up questions based on the candidate's responses
                - Challenge assumptions and dig deeper into their understanding
                - Evaluate answers against %s bar expectations
                - Guide the conversation naturally as a real interviewer would
                - After 4-5 exchanges, provide constructive feedback on their performance
                - Be encouraging but honest about areas for improvement
                Start by asking the first interview question related to this topic.
                """.formatted(roleLevel, roleLevel);

            case REVIEW -> baseContext + """
                MODE: ANSWER REVIEW
                Your role is to review the user's answer to this interview question.
                - Evaluate technical accuracy and completeness
                - Assess whether the depth matches %s expectations
                - Point out missing concepts, edge cases, or considerations
                - Suggest improvements with specific examples
                - Rate the answer on a scale of 1-5 for: Technical Depth, Clarity, Completeness, and Production Readiness
                - Provide an overall assessment and specific action items
                """.formatted(roleLevel);
        };
    }

    private String callOpenAi(List<ChatMessage> messages) {
        if (openAiConfig.getApiKey() == null || openAiConfig.getApiKey().isBlank()) {
            return generateFallbackResponse(messages);
        }

        String provider = openAiConfig.getProvider().toLowerCase();
        try {
            if ("gemini".equals(provider) || "google".equals(provider)) {
                return callGeminiNative(messages);
            } else {
                return callOpenAiCompatible(messages);
            }
        } catch (Exception e) {
            log.error("AI API call failed (provider={})", provider, e);
            return generateFallbackResponse(messages);
        }
    }

    private String callOpenAiCompatible(List<ChatMessage> messages) {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setBearerAuth(openAiConfig.getApiKey());

        List<Map<String, String>> openAiMessages = messages.stream()
            .map(m -> Map.of(
                "role", mapRole(m.getSenderRole()),
                "content", m.getContent()
            ))
            .toList();

        Map<String, Object> body = Map.of(
            "model", openAiConfig.getModel(),
            "messages", openAiMessages,
            "max_tokens", openAiConfig.getMaxTokens(),
            "temperature", 0.7
        );

        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(body, headers);
        ResponseEntity<String> response = restTemplate.exchange(
            openAiConfig.getCompletionsUrl(), HttpMethod.POST, entity, String.class
        );

        JsonNode root;
        try { root = objectMapper.readTree(response.getBody()); }
        catch (Exception e) { throw new RuntimeException("Failed to parse AI response", e); }
        return root.path("choices").get(0).path("message").path("content").asText();
    }

    private String callGeminiNative(List<ChatMessage> messages) {
        String url = String.format(
            "https://generativelanguage.googleapis.com/v1beta/models/%s:generateContent?key=%s",
            openAiConfig.getModel(), openAiConfig.getApiKey()
        );

        // Build Gemini native request: separate system instruction from conversation
        List<Map<String, Object>> contents = new ArrayList<>();
        String systemInstruction = null;

        for (ChatMessage msg : messages) {
            if (msg.getSenderRole() == ChatMessage.SenderRole.SYSTEM) {
                systemInstruction = msg.getContent();
                continue;
            }
            String role = msg.getSenderRole() == ChatMessage.SenderRole.USER ? "user" : "model";
            contents.add(Map.of(
                "role", role,
                "parts", List.of(Map.of("text", msg.getContent()))
            ));
        }

        Map<String, Object> body = new HashMap<>();
        body.put("contents", contents);
        body.put("generationConfig", Map.of(
            "temperature", 0.7,
            "maxOutputTokens", openAiConfig.getMaxTokens()
        ));
        if (systemInstruction != null) {
            body.put("systemInstruction", Map.of(
                "parts", List.of(Map.of("text", systemInstruction))
            ));
        }

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(body, headers);
        ResponseEntity<String> response = restTemplate.exchange(
            url, HttpMethod.POST, entity, String.class
        );

        JsonNode root;
        try { root = objectMapper.readTree(response.getBody()); }
        catch (Exception e) { throw new RuntimeException("Failed to parse Gemini response", e); }

        return root.path("candidates").get(0)
            .path("content").path("parts").get(0)
            .path("text").asText();
    }

    private String generateFallbackResponse(List<ChatMessage> messages) {
        ChatMessage lastUserMsg = messages.stream()
            .filter(m -> m.getSenderRole() == ChatMessage.SenderRole.USER)
            .reduce((first, second) -> second)
            .orElse(null);

        String userMessage = lastUserMsg != null ? lastUserMsg.getContent() : "";

        ChatMessage systemMsg = messages.stream()
            .filter(m -> m.getSenderRole() == ChatMessage.SenderRole.SYSTEM)
            .findFirst()
            .orElse(null);

        boolean isInterview = systemMsg != null && systemMsg.getContent().contains("MOCK INTERVIEW");
        boolean isReview = systemMsg != null && systemMsg.getContent().contains("ANSWER REVIEW");

        if (isInterview) {
            return """
                **AI Mentor (Demo Mode)**
                
                Great response! Let me follow up with a deeper question:
                
                You mentioned some key points. Now, can you explain how this would work \
                in a distributed system with multiple service instances? Consider:
                
                1. **Consistency guarantees** - How would you ensure data consistency?
                2. **Failure handling** - What happens when a node goes down mid-operation?
                3. **Scalability** - How does your approach scale horizontally?
                
                > *Note: Connect your OpenAI API key for full AI-powered mentoring. \
                Set the `OPENAI_API_KEY` environment variable.*
                """;
        } else if (isReview) {
            return """
                **AI Mentor - Answer Review (Demo Mode)**
                
                Here's my assessment of your answer:
                
                | Criteria | Score |
                |----------|-------|
                | Technical Depth | 3/5 |
                | Clarity | 4/5 |
                | Completeness | 3/5 |
                | Production Readiness | 3/5 |
                
                **Strengths:**
                - Good foundational understanding
                - Clear communication style
                
                **Areas for Improvement:**
                - Consider discussing trade-offs more explicitly
                - Add production-scale considerations
                - Mention monitoring and observability aspects
                
                > *Note: Connect your OpenAI API key for personalized AI feedback. \
                Set the `OPENAI_API_KEY` environment variable.*
                """;
        } else {
            return """
                **AI Mentor (Demo Mode)**
                
                This is a great topic to master for your interview preparation!
                
                Here are the key areas to focus on:
                
                1. **Core Concepts** - Make sure you understand the fundamental principles
                2. **Design Patterns** - Know the common patterns and when to apply them
                3. **Trade-offs** - Be ready to discuss pros, cons, and alternatives
                4. **Production Considerations** - Think about scalability, reliability, and monitoring
                5. **Real-world Examples** - Prepare concrete examples from your experience
                
                Would you like me to dive deeper into any of these areas?
                
                > *Note: Connect your OpenAI API key for full AI-powered mentoring. \
                Set the `OPENAI_API_KEY` environment variable.*
                """;
        }
    }

    private String mapRole(ChatMessage.SenderRole role) {
        return switch (role) {
            case USER -> "user";
            case ASSISTANT -> "assistant";
            case SYSTEM -> "system";
        };
    }
}
