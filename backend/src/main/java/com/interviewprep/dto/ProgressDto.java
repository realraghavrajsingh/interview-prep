package com.interviewprep.dto;

import com.interviewprep.entity.UserProgress;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data @AllArgsConstructor @Builder
public class ProgressDto {
    private Long id;
    private Long questionId;
    private UserProgress.Status status;
    private Integer confidenceLevel;
    private String notes;

    public static ProgressDto from(UserProgress p) {
        return ProgressDto.builder()
            .id(p.getId())
            .questionId(p.getQuestion().getId())
            .status(p.getStatus())
            .confidenceLevel(p.getConfidenceLevel())
            .notes(p.getNotes())
            .build();
    }
}
