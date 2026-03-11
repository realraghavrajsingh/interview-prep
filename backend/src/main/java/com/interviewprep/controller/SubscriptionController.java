package com.interviewprep.controller;

import com.interviewprep.entity.Subscription;
import com.interviewprep.entity.SubscriptionPlan;
import com.interviewprep.entity.User;
import com.interviewprep.security.SecurityUtils;
import com.interviewprep.service.SubscriptionService;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/subscriptions")
@RequiredArgsConstructor
public class SubscriptionController {

    private final SubscriptionService subscriptionService;

    @GetMapping("/plans")
    public ResponseEntity<List<SubscriptionPlan>> getPlans() {
        return ResponseEntity.ok(subscriptionService.getActivePlans());
    }

    @GetMapping("/current")
    public ResponseEntity<Map<String, Object>> getCurrentSubscription() {
        User user = SecurityUtils.getCurrentUser();
        Subscription sub = subscriptionService.getUserSubscription(user.getId());
        SubscriptionPlan plan = subscriptionService.getUserPlan(user.getId());
        SubscriptionService.UsageSummary usage = subscriptionService.getUsageSummary(user.getId());

        return ResponseEntity.ok(Map.of(
            "plan", Map.of(
                "name", plan.getName(),
                "displayName", plan.getDisplayName(),
                "features", plan.getFeatures(),
                "priceMonthlyCents", plan.getPriceMonthlyCents(),
                "priceYearlyCents", plan.getPriceYearlyCents()
            ),
            "subscription", sub != null ? Map.of(
                "status", sub.getStatus(),
                "billingCycle", sub.getBillingCycle(),
                "currentPeriodEnd", sub.getCurrentPeriodEnd() != null ? sub.getCurrentPeriodEnd().toString() : ""
            ) : Map.of("status", "NONE"),
            "usage", usage
        ));
    }

    @PostMapping("/subscribe")
    public ResponseEntity<Map<String, Object>> subscribe(@RequestBody SubscribeRequest request) {
        User user = SecurityUtils.getCurrentUser();
        Subscription.BillingCycle cycle = "YEARLY".equalsIgnoreCase(request.getBillingCycle())
            ? Subscription.BillingCycle.YEARLY : Subscription.BillingCycle.MONTHLY;
        Subscription sub = subscriptionService.createSubscription(user.getId(), request.getPlanName(), cycle);

        return ResponseEntity.ok(Map.of(
            "message", "Subscription created successfully",
            "planName", sub.getPlan().getName(),
            "status", sub.getStatus().name()
        ));
    }

    @PostMapping("/webhook/stripe")
    public ResponseEntity<Void> stripeWebhook(@RequestBody Map<String, Object> payload) {
        @SuppressWarnings("unchecked")
        Map<String, Object> data = (Map<String, Object>) payload.get("data");
        @SuppressWarnings("unchecked")
        Map<String, Object> object = data != null ? (Map<String, Object>) data.get("object") : Map.of();
        String subId = (String) object.getOrDefault("subscription", "");
        String eventType = (String) payload.getOrDefault("type", "");

        if (!subId.isEmpty()) {
            subscriptionService.handleStripeWebhook(subId, eventType);
        }
        return ResponseEntity.ok().build();
    }

    @Data
    static class SubscribeRequest {
        private String planName;
        private String billingCycle;
    }
}
