package com.interviewprep.dto;

import com.interviewprep.entity.ChatSession;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class ChatRequest {
    @NotNull
    private Long questionId;
    @NotNull
    private ChatSession.Mode mode;
    @NotBlank
    private String message;
    private Long sessionId;
}
