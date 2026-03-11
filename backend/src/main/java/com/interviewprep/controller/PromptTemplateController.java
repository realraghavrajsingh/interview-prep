package com.interviewprep.controller;

import com.interviewprep.entity.PromptTemplate;
import com.interviewprep.entity.User;
import com.interviewprep.security.SecurityUtils;
import com.interviewprep.service.PromptTemplateService;
import com.interviewprep.service.SubscriptionService;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/templates")
@RequiredArgsConstructor
public class PromptTemplateController {

    private final PromptTemplateService templateService;
    private final SubscriptionService subscriptionService;

    @GetMapping
    public ResponseEntity<List<Map<String, Object>>> getAllTemplates(
        @RequestParam(required = false) String category,
        @RequestParam(required = false) String mode
    ) {
        List<PromptTemplate> templates;
        if (category != null) {
            templates = templateService.getByCategory(category);
        } else if (mode != null) {
            templates = templateService.getByMode(mode);
        } else {
            templates = templateService.getAllTemplates();
        }

        List<Map<String, Object>> result = templates.stream().map(t -> {
            Map<String, Object> m = new HashMap<>();
            m.put("id", t.getId());
            m.put("slug", t.getSlug());
            m.put("name", t.getName());
            m.put("description", t.getDescription() != null ? t.getDescription() : "");
            m.put("category", t.getCategory());
            m.put("targetRole", t.getTargetRole());
            m.put("mode", t.getMode());
            m.put("variables", t.getVariables());
            m.put("isPremium", t.getIsPremium());
            return m;
        }).toList();

        return ResponseEntity.ok(result);
    }

    @GetMapping("/{slug}")
    public ResponseEntity<Map<String, Object>> getTemplate(@PathVariable String slug) {
        PromptTemplate t = templateService.getBySlug(slug);
        Map<String, Object> m = new HashMap<>();
        m.put("id", t.getId());
        m.put("slug", t.getSlug());
        m.put("name", t.getName());
        m.put("description", t.getDescription() != null ? t.getDescription() : "");
        m.put("category", t.getCategory());
        m.put("targetRole", t.getTargetRole());
        m.put("mode", t.getMode());
        m.put("systemPrompt", t.getSystemPrompt());
        m.put("userPromptTemplate", t.getUserPromptTemplate());
        m.put("variables", t.getVariables());
        m.put("isPremium", t.getIsPremium());
        return ResponseEntity.ok(m);
    }

    @PostMapping("/{slug}/render")
    public ResponseEntity<Map<String, String>> renderTemplate(
        @PathVariable String slug,
        @RequestBody RenderRequest request
    ) {
        User user = SecurityUtils.getCurrentUser();
        PromptTemplate template = templateService.getBySlug(slug);

        if (template.getIsPremium() && !subscriptionService.canAccessPremiumTemplate(user.getId())) {
            throw new IllegalArgumentException("Premium template requires Pro or higher subscription");
        }

        String systemPrompt = templateService.renderSystemPrompt(template, request.getVariables());
        String userPrompt = templateService.renderUserPrompt(template, request.getVariables());

        subscriptionService.trackUsage(user.getId(), com.interviewprep.entity.UsageRecord.UsageType.TEMPLATE_USE);

        return ResponseEntity.ok(Map.of(
            "systemPrompt", systemPrompt,
            "userPrompt", userPrompt
        ));
    }

    @Data
    static class RenderRequest {
        private Map<String, String> variables;
    }
}
