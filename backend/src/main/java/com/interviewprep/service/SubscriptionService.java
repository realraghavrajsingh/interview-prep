package com.interviewprep.service;

import com.interviewprep.entity.*;
import com.interviewprep.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Service
@RequiredArgsConstructor
public class SubscriptionService {

    private final SubscriptionRepository subscriptionRepository;
    private final SubscriptionPlanRepository planRepository;
    private final UsageRecordRepository usageRepository;

    @Transactional(readOnly = true)
    public List<SubscriptionPlan> getActivePlans() {
        return planRepository.findByIsActiveTrueOrderBySortOrderAsc();
    }

    @Transactional(readOnly = true)
    public Subscription getUserSubscription(Long userId) {
        return subscriptionRepository.findByUserId(userId).orElse(null);
    }

    @Transactional(readOnly = true)
    public SubscriptionPlan getUserPlan(Long userId) {
        return subscriptionRepository.findByUserId(userId)
            .map(Subscription::getPlan)
            .orElseGet(() -> planRepository.findByName("free")
                .orElseThrow(() -> new IllegalStateException("Free plan not configured")));
    }

    @Transactional
    public Subscription createSubscription(Long userId, String planName, Subscription.BillingCycle cycle) {
        SubscriptionPlan plan = planRepository.findByName(planName)
            .orElseThrow(() -> new IllegalArgumentException("Plan not found: " + planName));

        Subscription sub = subscriptionRepository.findByUserId(userId).orElse(null);
        if (sub != null) {
            sub.setPlan(plan);
            sub.setBillingCycle(cycle);
            sub.setStatus(Subscription.Status.ACTIVE);
            sub.setCurrentPeriodStart(Instant.now());
            sub.setCurrentPeriodEnd(Instant.now().plus(cycle == Subscription.BillingCycle.YEARLY ? 365 : 30, ChronoUnit.DAYS));
            return subscriptionRepository.save(sub);
        }

        sub = Subscription.builder()
            .user(User.builder().id(userId).build())
            .plan(plan)
            .billingCycle(cycle)
            .status(Subscription.Status.ACTIVE)
            .currentPeriodStart(Instant.now())
            .currentPeriodEnd(Instant.now().plus(cycle == Subscription.BillingCycle.YEARLY ? 365 : 30, ChronoUnit.DAYS))
            .build();

        return subscriptionRepository.save(sub);
    }

    @Transactional
    public Subscription handleStripeWebhook(String stripeSubscriptionId, String eventType) {
        Subscription sub = subscriptionRepository.findByStripeSubscriptionId(stripeSubscriptionId)
            .orElseThrow(() -> new IllegalArgumentException("Subscription not found"));

        switch (eventType) {
            case "invoice.paid" -> {
                sub.setStatus(Subscription.Status.ACTIVE);
                sub.setCurrentPeriodEnd(Instant.now().plus(
                    sub.getBillingCycle() == Subscription.BillingCycle.YEARLY ? 365 : 30, ChronoUnit.DAYS));
            }
            case "invoice.payment_failed" -> sub.setStatus(Subscription.Status.PAST_DUE);
            case "customer.subscription.deleted" -> {
                sub.setStatus(Subscription.Status.CANCELLED);
                sub.setCancelledAt(Instant.now());
            }
        }
        return subscriptionRepository.save(sub);
    }

    @Transactional
    public void trackUsage(Long userId, UsageRecord.UsageType type) {
        LocalDate today = LocalDate.now();
        UsageRecord record = usageRepository.findByUserIdAndUsageTypeAndUsageDate(userId, type, today)
            .orElse(UsageRecord.builder()
                .user(User.builder().id(userId).build())
                .usageType(type)
                .usageDate(today)
                .count(0)
                .build());
        record.setCount(record.getCount() + 1);
        usageRepository.save(record);
    }

    @Transactional(readOnly = true)
    public boolean canUseAiChat(Long userId) {
        SubscriptionPlan plan = getUserPlan(userId);
        if (plan.getMaxAiChatsDaily() == -1) return true;
        int used = usageRepository.countUsageForDate(userId, UsageRecord.UsageType.AI_CHAT, LocalDate.now());
        return used < plan.getMaxAiChatsDaily();
    }

    @Transactional(readOnly = true)
    public boolean canAccessPremiumTemplate(Long userId) {
        SubscriptionPlan plan = getUserPlan(userId);
        return !"free".equals(plan.getName());
    }

    @Transactional(readOnly = true)
    public UsageSummary getUsageSummary(Long userId) {
        SubscriptionPlan plan = getUserPlan(userId);
        LocalDate today = LocalDate.now();
        int aiChatsToday = usageRepository.countUsageForDate(userId, UsageRecord.UsageType.AI_CHAT, today);
        int questionsThisMonth = usageRepository.countUsageBetween(userId, UsageRecord.UsageType.QUESTION_VIEW,
            today.withDayOfMonth(1), today);

        return new UsageSummary(
            aiChatsToday, plan.getMaxAiChatsDaily(),
            questionsThisMonth, plan.getMaxQuestions(),
            plan.getName(), plan.getDisplayName()
        );
    }

    public record UsageSummary(
        int aiChatsUsedToday, int aiChatsLimit,
        int questionsViewedThisMonth, int questionsLimit,
        String planName, String planDisplayName
    ) {}
}
