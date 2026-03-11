package com.interviewprep.service;

import com.interviewprep.dto.DashboardDto;
import com.interviewprep.dto.ProgressDto;
import com.interviewprep.dto.ProgressUpdateRequest;
import com.interviewprep.entity.*;
import com.interviewprep.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProgressService {

    private final UserProgressRepository progressRepository;
    private final QuestionRepository questionRepository;
    private final CategoryRepository categoryRepository;

    @Transactional(readOnly = true)
    public List<ProgressDto> getUserProgress(Long userId) {
        return progressRepository.findByUserId(userId)
            .stream().map(ProgressDto::from).toList();
    }

    @Transactional
    public ProgressDto updateProgress(Long userId, Long questionId, ProgressUpdateRequest request) {
        Question question = questionRepository.findById(questionId)
            .orElseThrow(() -> new IllegalArgumentException("Question not found"));

        UserProgress progress = progressRepository.findByUserIdAndQuestionId(userId, questionId)
            .orElseGet(() -> UserProgress.builder()
                .user(User.builder().id(userId).build())
                .question(question)
                .build());

        progress.setStatus(request.getStatus());
        if (request.getConfidenceLevel() != null) {
            progress.setConfidenceLevel(request.getConfidenceLevel());
        }
        if (request.getNotes() != null) {
            progress.setNotes(request.getNotes());
        }

        return ProgressDto.from(progressRepository.save(progress));
    }

    @Transactional(readOnly = true)
    public DashboardDto getDashboard(Long userId, User.Role role) {
        Question.TargetRole targetRole;
        try {
            targetRole = Question.TargetRole.valueOf(role.name());
        } catch (IllegalArgumentException e) {
            targetRole = Question.TargetRole.SENIOR;
        }

        long totalQuestions = questionRepository.countByTargetRole(targetRole);
        long completed = progressRepository.countByUserIdAndStatus(userId, UserProgress.Status.COMPLETED);
        long inProgress = progressRepository.countByUserIdAndStatus(userId, UserProgress.Status.IN_PROGRESS);
        long needsReview = progressRepository.countByUserIdAndStatus(userId, UserProgress.Status.NEEDS_REVIEW);
        Double avgConfidence = progressRepository.averageConfidenceByUserId(userId);

        List<Category> categories = categoryRepository.findAllByOrderBySortOrderAsc();
        List<DashboardDto.CategoryProgress> categoryBreakdown = categories.stream()
            .map(cat -> DashboardDto.CategoryProgress.builder()
                .categoryId(cat.getId())
                .categoryName(cat.getName())
                .totalQuestions(questionRepository.countByCategory(cat.getId()))
                .completedQuestions(0)
                .build())
            .toList();

        return DashboardDto.builder()
            .totalQuestions(totalQuestions)
            .completedQuestions(completed)
            .inProgressQuestions(inProgress)
            .needsReviewQuestions(needsReview)
            .averageConfidence(avgConfidence)
            .categoryBreakdown(categoryBreakdown)
            .build();
    }
}
