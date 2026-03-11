package com.interviewprep.repository;

import com.interviewprep.entity.UserProgress;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface UserProgressRepository extends JpaRepository<UserProgress, Long> {

    Optional<UserProgress> findByUserIdAndQuestionId(Long userId, Long questionId);

    List<UserProgress> findByUserId(Long userId);

    @Query("SELECT COUNT(p) FROM UserProgress p WHERE p.user.id = :userId AND p.status = :status")
    long countByUserIdAndStatus(@Param("userId") Long userId, @Param("status") UserProgress.Status status);

    @Query("SELECT AVG(p.confidenceLevel) FROM UserProgress p WHERE p.user.id = :userId AND p.status = 'COMPLETED'")
    Double averageConfidenceByUserId(@Param("userId") Long userId);
}
