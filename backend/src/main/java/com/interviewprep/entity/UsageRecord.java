package com.interviewprep.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;

@Entity
@Table(name = "usage_records", uniqueConstraints = {
    @UniqueConstraint(columnNames = {"user_id", "usage_type", "usage_date"})
})
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class UsageRecord {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private UsageType usageType;

    @Column(nullable = false)
    private LocalDate usageDate;

    @Column(nullable = false)
    @Builder.Default
    private Integer count = 0;

    public enum UsageType {
        AI_CHAT, QUESTION_VIEW, ANSWER_VIEW, TEMPLATE_USE
    }
}
