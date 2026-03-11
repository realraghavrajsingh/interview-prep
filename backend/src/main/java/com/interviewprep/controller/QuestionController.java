package com.interviewprep.controller;

import com.interviewprep.dto.AnswerDto;
import com.interviewprep.dto.QuestionDto;
import com.interviewprep.entity.Question;
import com.interviewprep.service.QuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/questions")
@RequiredArgsConstructor
public class QuestionController {

    private final QuestionService questionService;

    @GetMapping
    public ResponseEntity<Page<QuestionDto>> list(
        @RequestParam(required = false) Long categoryId,
        @RequestParam(required = false) Question.Difficulty difficulty,
        @RequestParam(required = false) Question.TargetRole targetRole,
        @RequestParam(required = false) String search,
        @RequestParam(defaultValue = "0") int page,
        @RequestParam(defaultValue = "20") int size
    ) {
        PageRequest pageable = PageRequest.of(page, size, Sort.by("id").ascending());
        return ResponseEntity.ok(
            questionService.findFiltered(categoryId, difficulty, targetRole, search, pageable)
        );
    }

    @GetMapping("/{id}")
    public ResponseEntity<QuestionDto> getById(@PathVariable Long id) {
        return ResponseEntity.ok(questionService.findById(id));
    }

    @GetMapping("/{id}/answers")
    public ResponseEntity<List<AnswerDto>> getAnswers(@PathVariable Long id) {
        return ResponseEntity.ok(questionService.getAnswers(id));
    }
}
