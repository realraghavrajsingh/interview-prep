package com.interviewprep.repository;

import com.interviewprep.entity.PromptTemplate;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface PromptTemplateRepository extends JpaRepository<PromptTemplate, Long> {
    Optional<PromptTemplate> findBySlug(String slug);
    List<PromptTemplate> findByCategoryOrderBySortOrderAsc(String category);
    List<PromptTemplate> findByModeOrderBySortOrderAsc(String mode);
    List<PromptTemplate> findAllByOrderBySortOrderAsc();
}
