package com.interviewprep.service;

import com.interviewprep.entity.PromptTemplate;
import com.interviewprep.repository.PromptTemplateRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class PromptTemplateService {

    private final PromptTemplateRepository templateRepository;

    @Transactional(readOnly = true)
    public List<PromptTemplate> getAllTemplates() {
        return templateRepository.findAllByOrderBySortOrderAsc();
    }

    @Transactional(readOnly = true)
    public List<PromptTemplate> getByCategory(String category) {
        return templateRepository.findByCategoryOrderBySortOrderAsc(category);
    }

    @Transactional(readOnly = true)
    public List<PromptTemplate> getByMode(String mode) {
        return templateRepository.findByModeOrderBySortOrderAsc(mode);
    }

    @Transactional(readOnly = true)
    public PromptTemplate getBySlug(String slug) {
        return templateRepository.findBySlug(slug)
            .orElseThrow(() -> new IllegalArgumentException("Template not found: " + slug));
    }

    public String renderSystemPrompt(PromptTemplate template, Map<String, String> variables) {
        return substituteVariables(template.getSystemPrompt(), variables);
    }

    public String renderUserPrompt(PromptTemplate template, Map<String, String> variables) {
        return substituteVariables(template.getUserPromptTemplate(), variables);
    }

    private String substituteVariables(String text, Map<String, String> variables) {
        String result = text;
        for (Map.Entry<String, String> entry : variables.entrySet()) {
            result = result.replace("{{" + entry.getKey() + "}}", entry.getValue());
        }
        return result;
    }
}
