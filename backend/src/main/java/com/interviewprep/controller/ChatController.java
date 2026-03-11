package com.interviewprep.controller;

import com.interviewprep.dto.ChatRequest;
import com.interviewprep.dto.ChatResponseDto;
import com.interviewprep.entity.User;
import com.interviewprep.security.SecurityUtils;
import com.interviewprep.service.AiMentorService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/chat")
@RequiredArgsConstructor
public class ChatController {

    private final AiMentorService aiMentorService;

    @PostMapping
    public ResponseEntity<ChatResponseDto> chat(@Valid @RequestBody ChatRequest request) {
        User user = SecurityUtils.getCurrentUser();
        return ResponseEntity.ok(aiMentorService.chat(user, request));
    }
}
