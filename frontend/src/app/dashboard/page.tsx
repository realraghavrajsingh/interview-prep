"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { useAuth } from "@/lib/auth-context";
import { api } from "@/lib/api";
import type { Dashboard } from "@/lib/types";
import Navbar from "@/components/Navbar";
import LoadingSpinner from "@/components/LoadingSpinner";
import Link from "next/link";
import {
  CheckCircle2, Clock, AlertTriangle, TrendingUp,
  BookOpen, MessageSquare, Target, ChevronRight,
} from "lucide-react";

export default function DashboardPage() {
  const { user, loading: authLoading } = useAuth();
  const router = useRouter();
  const [dashboard, setDashboard] = useState<Dashboard | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!authLoading && !user) {
      router.push("/auth");
      return;
    }
    if (user) {
      api.progress.dashboard().then(setDashboard).catch(console.error).finally(() => setLoading(false));
    }
  }, [user, authLoading, router]);

  if (authLoading || loading) {
    return (
      <>
        <Navbar />
        <LoadingSpinner className="mt-32" />
      </>
    );
  }

  if (!user || !dashboard) return null;

  const roleLabels: Record<string, string> = {
    SENIOR: "Senior Engineer", STAFF: "Staff Engineer", QA: "QA Engineer",
    DEVOPS: "DevOps Engineer", ARCHITECT: "Architect",
  };
  const roleLabel = roleLabels[user.role] || user.role;
  const completionPct = dashboard.totalQuestions > 0
    ? Math.round((dashboard.completedQuestions / dashboard.totalQuestions) * 100) : 0;

  const stats = [
    { label: "Total Questions", value: dashboard.totalQuestions, icon: BookOpen, color: "text-brand-400", bg: "bg-brand-500/10" },
    { label: "Completed", value: dashboard.completedQuestions, icon: CheckCircle2, color: "text-emerald-400", bg: "bg-emerald-500/10" },
    { label: "In Progress", value: dashboard.inProgressQuestions, icon: Clock, color: "text-amber-400", bg: "bg-amber-500/10" },
    { label: "Needs Review", value: dashboard.needsReviewQuestions, icon: AlertTriangle, color: "text-orange-400", bg: "bg-orange-500/10" },
  ];

  return (
    <>
      <Navbar />
      <main className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <div className="mb-8">
          <h1 className="text-3xl font-bold theme-text">
            Welcome back, {user.name.split(" ")[0]}
          </h1>
          <p className="mt-1 theme-text-secondary">
            Preparing for <span className="text-brand-400 font-medium">{roleLabel}</span> interviews
          </p>
        </div>

        {/* Progress Overview */}
        <div className="mb-8 card">
          <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
            <div>
              <h2 className="text-lg font-semibold theme-text">Overall Progress</h2>
              <p className="text-sm theme-text-secondary">
                {dashboard.completedQuestions} of {dashboard.totalQuestions} questions completed
              </p>
            </div>
            <div className="flex items-center gap-3">
              <div className="text-3xl font-bold text-brand-400">{completionPct}%</div>
              {dashboard.averageConfidence && (
                <div className="flex items-center gap-1 text-sm theme-text-secondary">
                  <TrendingUp size={14} className="text-emerald-400" />
                  Avg confidence: {dashboard.averageConfidence.toFixed(1)}/5
                </div>
              )}
            </div>
          </div>
          <div className="mt-4 h-3 overflow-hidden rounded-full bg-gray-200 dark:bg-gray-800">
            <div
              className="h-full rounded-full bg-gradient-to-r from-brand-600 to-purple-500 transition-all duration-500"
              style={{ width: `${completionPct}%` }}
            />
          </div>
        </div>

        {/* Stats Cards */}
        <div className="mb-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          {stats.map((s) => (
            <div key={s.label} className="card flex items-center gap-4">
              <div className={`rounded-lg ${s.bg} p-3 ${s.color}`}>
                <s.icon size={20} />
              </div>
              <div>
                <div className="text-2xl font-bold theme-text">{s.value}</div>
                <div className="text-sm theme-text-secondary">{s.label}</div>
              </div>
            </div>
          ))}
        </div>

        {/* Category Breakdown */}
        <div className="mb-8">
          <h2 className="mb-4 text-lg font-semibold theme-text">Categories</h2>
          <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            {dashboard.categoryBreakdown.map((cat) => (
              <Link
                key={cat.categoryId}
                href={`/questions?categoryId=${cat.categoryId}`}
                className="card group flex items-center justify-between hover:border-brand-500/30 transition-all"
              >
                <div>
                  <div className="font-medium theme-text group-hover:text-brand-500 dark:group-hover:text-brand-400 transition-colors">
                    {cat.categoryName}
                  </div>
                  <div className="mt-1 text-sm theme-text-muted">
                    {cat.totalQuestions} questions
                  </div>
                </div>
                <ChevronRight size={16} className="text-gray-600 group-hover:text-brand-400 transition-colors" />
              </Link>
            ))}
          </div>
        </div>

        {/* Quick Actions */}
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          <Link href="/questions" className="card group hover:border-brand-500/30 transition-all cursor-pointer">
            <div className="flex items-center gap-3">
              <div className="rounded-lg bg-brand-500/10 p-3 text-brand-400">
                <BookOpen size={24} />
              </div>
              <div>
                <h3 className="font-semibold theme-text group-hover:text-brand-500 dark:group-hover:text-brand-400 transition-colors">
                  Browse Questions
                </h3>
                <p className="text-sm theme-text-secondary">Explore the knowledge base</p>
              </div>
            </div>
          </Link>

          <Link href="/chat" className="card group hover:border-purple-500/30 transition-all cursor-pointer">
            <div className="flex items-center gap-3">
              <div className="rounded-lg bg-purple-500/10 p-3 text-purple-400">
                <MessageSquare size={24} />
              </div>
              <div>
                <h3 className="font-semibold theme-text group-hover:text-purple-500 dark:group-hover:text-purple-400 transition-colors">
                  AI Mentor
                </h3>
                <p className="text-sm theme-text-secondary">Get personalized guidance</p>
              </div>
            </div>
          </Link>

          <Link href="/questions?difficulty=HARD" className="card group hover:border-orange-500/30 transition-all cursor-pointer">
            <div className="flex items-center gap-3">
              <div className="rounded-lg bg-orange-500/10 p-3 text-orange-400">
                <Target size={24} />
              </div>
              <div>
                <h3 className="font-semibold theme-text group-hover:text-orange-500 dark:group-hover:text-orange-400 transition-colors">
                  Challenge Mode
                </h3>
                <p className="text-sm theme-text-secondary">Tackle hard & expert questions</p>
              </div>
            </div>
          </Link>
        </div>
      </main>
    </>
  );
}
