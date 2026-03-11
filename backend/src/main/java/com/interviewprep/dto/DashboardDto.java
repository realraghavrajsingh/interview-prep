package com.interviewprep.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import java.util.List;

@Data @AllArgsConstructor @Builder
public class DashboardDto {
    private long totalQuestions;
    private long completedQuestions;
    private long inProgressQuestions;
    private long needsReviewQuestions;
    private Double averageConfidence;
    private List<CategoryProgress> categoryBreakdown;

    @Data @AllArgsConstructor @Builder
    public static class CategoryProgress {
        private Long categoryId;
        private String categoryName;
        private long totalQuestions;
        private long completedQuestions;
    }
}
