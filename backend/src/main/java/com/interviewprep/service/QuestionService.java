package com.interviewprep.service;

import com.interviewprep.dto.AnswerDto;
import com.interviewprep.dto.QuestionDto;
import com.interviewprep.entity.Question;
import com.interviewprep.repository.AnswerRepository;
import com.interviewprep.repository.QuestionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class QuestionService {

    private final QuestionRepository questionRepository;
    private final AnswerRepository answerRepository;

    @Transactional(readOnly = true)
    public Page<QuestionDto> findFiltered(Long categoryId, Question.Difficulty difficulty,
                                          Question.TargetRole targetRole, String search,
                                          Pageable pageable) {
        String safeSearch = (search != null && !search.isBlank()) ? search : "";
        return questionRepository.findFiltered(categoryId, difficulty, targetRole, safeSearch, pageable)
            .map(QuestionDto::from);
    }

    @Transactional(readOnly = true)
    public QuestionDto findById(Long id) {
        Question q = questionRepository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Question not found: " + id));
        return QuestionDto.from(q);
    }

    @Transactional(readOnly = true)
    public List<AnswerDto> getAnswers(Long questionId) {
        return answerRepository.findByQuestionIdOrderByCreatedAtAsc(questionId)
            .stream().map(AnswerDto::from).toList();
    }
}
