package com.interviewprep.controller;

import com.interviewprep.dto.DashboardDto;
import com.interviewprep.dto.ProgressDto;
import com.interviewprep.dto.ProgressUpdateRequest;
import com.interviewprep.entity.User;
import com.interviewprep.security.SecurityUtils;
import com.interviewprep.service.ProgressService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/progress")
@RequiredArgsConstructor
public class ProgressController {

    private final ProgressService progressService;

    @GetMapping
    public ResponseEntity<List<ProgressDto>> getMyProgress() {
        User user = SecurityUtils.getCurrentUser();
        return ResponseEntity.ok(progressService.getUserProgress(user.getId()));
    }

    @PutMapping("/questions/{questionId}")
    public ResponseEntity<ProgressDto> updateProgress(
        @PathVariable Long questionId,
        @Valid @RequestBody ProgressUpdateRequest request
    ) {
        User user = SecurityUtils.getCurrentUser();
        return ResponseEntity.ok(progressService.updateProgress(user.getId(), questionId, request));
    }

    @GetMapping("/dashboard")
    public ResponseEntity<DashboardDto> getDashboard() {
        User user = SecurityUtils.getCurrentUser();
        return ResponseEntity.ok(progressService.getDashboard(user.getId(), user.getRole()));
    }
}
