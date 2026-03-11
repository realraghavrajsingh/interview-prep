package com.interviewprep.entity;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "prompt_templates")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class PromptTemplate {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false, length = 100)
    private String slug;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(length = 500)
    private String description;

    @Column(nullable = false, length = 50)
    private String category;

    @Column(nullable = false, length = 20)
    @Builder.Default
    private String targetRole = "BOTH";

    @Column(nullable = false, length = 20)
    @Builder.Default
    private String mode = "EXPLAIN";

    @Column(nullable = false, length = 5000)
    private String systemPrompt;

    @Column(nullable = false, length = 2000)
    private String userPromptTemplate;

    @JsonIgnore
    @Column(name = "variables")
    private String variablesJson;

    @Column(nullable = false)
    @Builder.Default
    private Boolean isPremium = false;

    @Column(nullable = false)
    @Builder.Default
    private Integer sortOrder = 0;

    @Column(nullable = false, updatable = false)
    @Builder.Default
    private Instant createdAt = Instant.now();

    @Transient
    public List<String> getVariables() {
        if (variablesJson == null) return new ArrayList<>();
        try { return MAPPER.readValue(variablesJson, new TypeReference<>() {}); }
        catch (Exception e) { return new ArrayList<>(); }
    }
}
