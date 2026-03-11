package com.interviewprep.config;

import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.client.RestTemplate;

@Configuration
@Getter
public class OpenAiConfig {

    @Value("${app.ai.provider:gemini}")
    private String provider;

    @Value("${app.ai.api-key:}")
    private String apiKey;

    @Value("${app.ai.model:gemini-2.0-flash}")
    private String model;

    @Value("${app.ai.max-tokens:2000}")
    private int maxTokens;

    @Value("${app.ai.base-url:}")
    private String baseUrl;

    public String getCompletionsUrl() {
        if (baseUrl != null && !baseUrl.isBlank()) {
            return baseUrl.endsWith("/") ? baseUrl + "chat/completions" : baseUrl + "/chat/completions";
        }
        return switch (provider.toLowerCase()) {
            case "gemini", "google" ->
                "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions";
            case "openai" ->
                "https://api.openai.com/v1/chat/completions";
            default ->
                "https://api.openai.com/v1/chat/completions";
        };
    }

    @Bean
    public RestTemplate restTemplate() {
        return new RestTemplate();
    }
}
