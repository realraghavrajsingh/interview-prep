package com.interviewprep.repository;

import com.interviewprep.entity.Question;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface QuestionRepository extends JpaRepository<Question, Long> {

    @Query("""
        SELECT q FROM Question q JOIN FETCH q.category
        WHERE (:categoryId IS NULL OR q.category.id = :categoryId)
          AND (:difficulty IS NULL OR q.difficulty = :difficulty)
          AND (:targetRole IS NULL OR q.targetRole = :targetRole OR q.targetRole = 'BOTH')
          AND (:search = '' OR LOWER(q.title) LIKE LOWER(CONCAT('%', :search, '%'))
               OR LOWER(q.content) LIKE LOWER(CONCAT('%', :search, '%')))
    """)
    Page<Question> findFiltered(
        @Param("categoryId") Long categoryId,
        @Param("difficulty") Question.Difficulty difficulty,
        @Param("targetRole") Question.TargetRole targetRole,
        @Param("search") String search,
        Pageable pageable
    );

    @Query("SELECT COUNT(q) FROM Question q WHERE q.category.id = :categoryId")
    long countByCategory(@Param("categoryId") Long categoryId);

    @Query("""
        SELECT COUNT(q) FROM Question q
        WHERE q.targetRole = :role OR q.targetRole = 'BOTH'
    """)
    long countByTargetRole(@Param("role") Question.TargetRole role);
}
