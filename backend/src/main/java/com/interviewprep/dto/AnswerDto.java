package com.interviewprep.dto;

import com.interviewprep.entity.Answer;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data @AllArgsConstructor @Builder
public class AnswerDto {
    private Long id;
    private Long questionId;
    private Answer.StructuredAnswer content;
    private Answer.AuthorType authorType;

    public static AnswerDto from(Answer a) {
        return AnswerDto.builder()
            .id(a.getId())
            .questionId(a.getQuestion().getId())
            .content(a.getContent())
            .authorType(a.getAuthorType())
            .build();
    }
}
