package com.interviewprep.dto;

import com.interviewprep.entity.Question;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import java.util.List;

@Data @AllArgsConstructor @Builder
public class QuestionDto {
    private Long id;
    private String title;
    private String content;
    private Long categoryId;
    private String categoryName;
    private Question.Difficulty difficulty;
    private Question.TargetRole targetRole;
    private List<String> tags;

    public static QuestionDto from(Question q) {
        return QuestionDto.builder()
            .id(q.getId())
            .title(q.getTitle())
            .content(q.getContent())
            .categoryId(q.getCategory().getId())
            .categoryName(q.getCategory().getName())
            .difficulty(q.getDifficulty())
            .targetRole(q.getTargetRole())
            .tags(q.getTags())
            .build();
    }
}
