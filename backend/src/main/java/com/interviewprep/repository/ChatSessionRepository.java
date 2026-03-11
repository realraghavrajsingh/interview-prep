package com.interviewprep.repository;

import com.interviewprep.entity.ChatSession;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ChatSessionRepository extends JpaRepository<ChatSession, Long> {
    List<ChatSession> findByUserIdOrderByCreatedAtDesc(Long userId);
    List<ChatSession> findByUserIdAndQuestionIdOrderByCreatedAtDesc(Long userId, Long questionId);
}
