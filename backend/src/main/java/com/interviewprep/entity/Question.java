package com.interviewprep.entity;

import jakarta.persistence.*;
import lombok.*;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "questions", indexes = {
    @Index(name = "idx_question_category", columnList = "category_id"),
    @Index(name = "idx_question_difficulty", columnList = "difficulty"),
    @Index(name = "idx_question_target_role", columnList = "targetRole")
})
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Question {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 500)
    private String title;

    @Column(nullable = false)
    private String content;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id", nullable = false)
    private Category category;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private Difficulty difficulty;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private TargetRole targetRole;

    @Column(name = "tags")
    private String tagsJson;

    @Transient
    public List<String> getTags() {
        if (tagsJson == null || tagsJson.isBlank()) return new ArrayList<>();
        try { return MAPPER.readValue(tagsJson, new TypeReference<>() {}); }
        catch (Exception e) { return new ArrayList<>(); }
    }

    public void setTags(List<String> tags) {
        try { this.tagsJson = tags != null ? MAPPER.writeValueAsString(tags) : "[]"; }
        catch (Exception e) { this.tagsJson = "[]"; }
    }

    @Column(nullable = false, updatable = false)
    @Builder.Default
    private Instant createdAt = Instant.now();

    public enum Difficulty {
        EASY, MEDIUM, HARD, EXPERT
    }

    public enum TargetRole {
        SENIOR, STAFF, QA, DEVOPS, ARCHITECT, BOTH
    }
}
