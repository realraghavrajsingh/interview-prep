package com.interviewprep.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import java.util.List;

@Data @AllArgsConstructor @Builder
public class ChatResponseDto {
    private Long sessionId;
    private String reply;
    private List<MessageDto> history;

    @Data @AllArgsConstructor @Builder
    public static class MessageDto {
        private String role;
        private String content;
        private String timestamp;
    }
}
