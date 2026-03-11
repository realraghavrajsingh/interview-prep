package com.interviewprep.entity;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.persistence.*;
import lombok.*;
import java.time.Instant;

@Entity
@Table(name = "answers")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Answer {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    @Column(name = "content", nullable = false)
    private String contentJson;

    @Transient
    public StructuredAnswer getContent() {
        if (contentJson == null || contentJson.isBlank()) return null;
        try { return MAPPER.readValue(contentJson, StructuredAnswer.class); }
        catch (Exception e) { return null; }
    }

    public void setContent(StructuredAnswer content) {
        try { this.contentJson = content != null ? MAPPER.writeValueAsString(content) : null; }
        catch (Exception e) { this.contentJson = null; }
    }

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    @Builder.Default
    private AuthorType authorType = AuthorType.SYSTEM;

    @Column(nullable = false, updatable = false)
    @Builder.Default
    private Instant createdAt = Instant.now();

    public enum AuthorType {
        SYSTEM, USER
    }

    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class StructuredAnswer {
        private String explanation;
        private String codeExample;
        private String tradeoffs;
        private String pitfalls;
        private String seniorExpectation;
        private String staffExpectation;
        private String realWorldScenario;
    }
}
