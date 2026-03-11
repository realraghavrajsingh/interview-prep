"use client";

import { useEffect, useState } from "react";
import { useAuth } from "@/lib/auth-context";
import { api } from "@/lib/api";
import type { SubscriptionPlan, SubscriptionInfo } from "@/lib/types";
import Navbar from "@/components/Navbar";
import LoadingSpinner from "@/components/LoadingSpinner";
import { Check, Zap, Crown, Building2, Sparkles } from "lucide-react";

export default function PricingPage() {
  const { user } = useAuth();
  const [plans, setPlans] = useState<SubscriptionPlan[]>([]);
  const [currentSub, setCurrentSub] = useState<SubscriptionInfo | null>(null);
  const [billing, setBilling] = useState<"MONTHLY" | "YEARLY">("MONTHLY");
  const [loading, setLoading] = useState(true);
  const [subscribing, setSubscribing] = useState<string | null>(null);

  useEffect(() => {
    const load = async () => {
      try {
        const p = await api.subscriptions.plans();
        setPlans(p);
        if (user) {
          const sub = await api.subscriptions.current();
          setCurrentSub(sub);
        }
      } catch (e) { console.error(e); }
      finally { setLoading(false); }
    };
    load();
  }, [user]);

  const handleSubscribe = async (planName: string) => {
    if (!user) { window.location.href = "/auth"; return; }
    setSubscribing(planName);
    try {
      await api.subscriptions.subscribe(planName, billing);
      const sub = await api.subscriptions.current();
      setCurrentSub(sub);
    } catch (e) { console.error(e); }
    finally { setSubscribing(null); }
  };

  const planIcons: Record<string, typeof Zap> = {
    free: Sparkles, pro: Zap, team: Crown, enterprise: Building2,
  };

  const planColors: Record<string, string> = {
    free: "gray", pro: "brand", team: "purple", enterprise: "amber",
  };

  if (loading) return <><Navbar /><LoadingSpinner className="mt-32" /></>;

  return (
    <>
      <Navbar />
      <main className="mx-auto max-w-6xl px-4 py-12 sm:px-6 lg:px-8">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-extrabold theme-text">Choose Your Plan</h1>
          <p className="mt-3 text-lg theme-text-secondary">
            Invest in your career. Get the right preparation for Senior & Staff interviews.
          </p>

          <div className="mt-6 inline-flex items-center rounded-lg border p-1" style={{ borderColor: "var(--border)", background: "var(--bg-input)" }}>
            <button
              onClick={() => setBilling("MONTHLY")}
              className={`rounded-md px-4 py-2 text-sm font-medium transition-all ${
                billing === "MONTHLY" ? "bg-brand-600 text-white" : "theme-text-secondary hover:theme-text"
              }`}
            >
              Monthly
            </button>
            <button
              onClick={() => setBilling("YEARLY")}
              className={`rounded-md px-4 py-2 text-sm font-medium transition-all ${
                billing === "YEARLY" ? "bg-brand-600 text-white" : "theme-text-secondary hover:theme-text"
              }`}
            >
              Yearly <span className="text-emerald-400 text-xs ml-1">Save 17%</span>
            </button>
          </div>
        </div>

        <div className="grid gap-6 lg:grid-cols-4">
          {plans.map((plan) => {
            const Icon = planIcons[plan.name] || Sparkles;
            const color = planColors[plan.name] || "gray";
            const isCurrent = currentSub?.plan?.name === plan.name;
            const price = billing === "YEARLY"
              ? Math.round(plan.priceYearlyCents / 12)
              : plan.priceMonthlyCents;
            const isPopular = plan.name === "pro";

            return (
              <div
                key={plan.id}
                className={`card relative flex flex-col ${
                  isPopular ? "border-brand-500/50 ring-1 ring-brand-500/20" : ""
                }`}
              >
                {isPopular && (
                  <div className="absolute -top-3 left-1/2 -translate-x-1/2">
                    <span className="rounded-full bg-brand-600 px-3 py-1 text-xs font-semibold text-white">
                      Most Popular
                    </span>
                  </div>
                )}

                <div className={`inline-flex h-10 w-10 items-center justify-center rounded-lg bg-${color}-500/10 text-${color}-400 mb-4`}>
                  <Icon size={20} />
                </div>

                <h3 className="text-lg font-bold theme-text">{plan.displayName}</h3>

                <div className="mt-2 flex items-baseline gap-1">
                  {plan.priceMonthlyCents === 0 && plan.name !== "enterprise" ? (
                    <span className="text-3xl font-extrabold theme-text">Free</span>
                  ) : plan.name === "enterprise" ? (
                    <span className="text-2xl font-bold theme-text">Custom</span>
                  ) : (
                    <>
                      <span className="text-3xl font-extrabold theme-text">
                        ${(price / 100).toFixed(0)}
                      </span>
                      <span className="text-sm theme-text-muted">/month</span>
                    </>
                  )}
                </div>

                {billing === "YEARLY" && plan.priceYearlyCents > 0 && (
                  <p className="text-xs theme-text-muted mt-1">
                    ${(plan.priceYearlyCents / 100).toFixed(0)}/year billed annually
                  </p>
                )}

                <ul className="mt-6 flex-1 space-y-3">
                  {plan.features.map((feature, i) => (
                    <li key={i} className="flex items-start gap-2 text-sm">
                      <Check size={16} className="mt-0.5 flex-shrink-0 text-emerald-400" />
                      <span className="theme-text-secondary">{feature}</span>
                    </li>
                  ))}
                </ul>

                <div className="mt-6">
                  {isCurrent ? (
                    <button disabled className="btn-secondary w-full opacity-60">
                      Current Plan
                    </button>
                  ) : plan.name === "enterprise" ? (
                    <button className="btn-secondary w-full">Contact Sales</button>
                  ) : (
                    <button
                      onClick={() => handleSubscribe(plan.name)}
                      disabled={subscribing === plan.name}
                      className={`w-full ${isPopular ? "btn-primary" : "btn-secondary"}`}
                    >
                      {subscribing === plan.name ? "Processing..." : plan.name === "free" ? "Get Started" : "Upgrade"}
                    </button>
                  )}
                </div>
              </div>
            );
          })}
        </div>

        {currentSub && currentSub.subscription.status !== "NONE" && (
          <div className="mt-12 card">
            <h3 className="text-lg font-semibold theme-text mb-4">Current Usage</h3>
            <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
              <div>
                <div className="text-sm theme-text-muted">AI Chats Today</div>
                <div className="text-2xl font-bold theme-text">
                  {currentSub.usage.aiChatsUsedToday}
                  <span className="text-sm theme-text-muted font-normal">
                    /{currentSub.usage.aiChatsLimit === -1 ? "∞" : currentSub.usage.aiChatsLimit}
                  </span>
                </div>
              </div>
              <div>
                <div className="text-sm theme-text-muted">Questions This Month</div>
                <div className="text-2xl font-bold theme-text">
                  {currentSub.usage.questionsViewedThisMonth}
                  <span className="text-sm theme-text-muted font-normal">
                    /{currentSub.usage.questionsLimit === -1 ? "∞" : currentSub.usage.questionsLimit}
                  </span>
                </div>
              </div>
              <div>
                <div className="text-sm theme-text-muted">Billing Cycle</div>
                <div className="text-2xl font-bold theme-text">{currentSub.subscription.billingCycle || "—"}</div>
              </div>
              <div>
                <div className="text-sm theme-text-muted">Renews</div>
                <div className="text-lg font-bold theme-text">
                  {currentSub.subscription.currentPeriodEnd
                    ? new Date(currentSub.subscription.currentPeriodEnd).toLocaleDateString()
                    : "—"}
                </div>
              </div>
            </div>
          </div>
        )}
      </main>
    </>
  );
}
