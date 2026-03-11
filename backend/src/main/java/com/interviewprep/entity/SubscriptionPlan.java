package com.interviewprep.entity;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "subscription_plans")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class SubscriptionPlan {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false, length = 50)
    private String name;

    @Column(nullable = false, length = 100)
    private String displayName;

    @Column(nullable = false)
    @Builder.Default
    private Integer priceMonthlyCents = 0;

    @Column(nullable = false)
    @Builder.Default
    private Integer priceYearlyCents = 0;

    @Column(nullable = false)
    @Builder.Default
    private Integer maxQuestions = -1;

    @Column(nullable = false)
    @Builder.Default
    private Integer maxAiChatsDaily = 5;

    @Column(nullable = false)
    @Builder.Default
    private Integer maxTeamMembers = 1;

    @JsonIgnore
    @Column(name = "features")
    private String featuresJson;

    @Column(nullable = false)
    @Builder.Default
    private Boolean isActive = true;

    @Column(nullable = false)
    @Builder.Default
    private Integer sortOrder = 0;

    @Transient
    public List<String> getFeatures() {
        if (featuresJson == null) return new ArrayList<>();
        try { return MAPPER.readValue(featuresJson, new TypeReference<>() {}); }
        catch (Exception e) { return new ArrayList<>(); }
    }
}
