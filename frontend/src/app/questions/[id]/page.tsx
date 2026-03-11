"use client";

import { useEffect, useState } from "react";
import { useParams, useRouter } from "next/navigation";
import { api } from "@/lib/api";
import { useAuth } from "@/lib/auth-context";
import type { Question, Answer, ProgressStatus } from "@/lib/types";
import Navbar from "@/components/Navbar";
import DifficultyBadge from "@/components/DifficultyBadge";
import LoadingSpinner from "@/components/LoadingSpinner";
import ReactMarkdown from "react-markdown";
import Link from "next/link";
import {
  ArrowLeft, BookOpen, Code, AlertTriangle, Scale, Target,
  Building, MessageSquare, CheckCircle2, Clock, RotateCcw, Save,
} from "lucide-react";

export default function QuestionDetailPage() {
  const params = useParams();
  const router = useRouter();
  const { user } = useAuth();

  const [question, setQuestion] = useState<Question | null>(null);
  const [answers, setAnswers] = useState<Answer[]>([]);
  const [loading, setLoading] = useState(true);
  const [activeTab, setActiveTab] = useState<string>("explanation");
  const [status, setStatus] = useState<ProgressStatus>("NOT_STARTED");
  const [confidence, setConfidence] = useState(0);
  const [saving, setSaving] = useState(false);

  const id = Number(params.id);

  useEffect(() => {
    if (!id) return;
    Promise.all([
      api.questions.get(id),
      api.questions.getAnswers(id),
    ]).then(([q, a]) => {
      setQuestion(q);
      setAnswers(a);
    }).catch(console.error).finally(() => setLoading(false));
  }, [id]);

  const handleSaveProgress = async () => {
    if (!user) return;
    setSaving(true);
    try {
      await api.progress.update(id, { status, confidenceLevel: confidence });
    } catch (err) {
      console.error(err);
    } finally {
      setSaving(false);
    }
  };

  if (loading) {
    return (
      <>
        <Navbar />
        <LoadingSpinner className="mt-32" />
      </>
    );
  }

  if (!question) return null;

  const answer = answers[0];
  const content = answer?.content;

  const tabs = [
    { id: "explanation", label: "Explanation", icon: BookOpen },
    { id: "code", label: "Code Example", icon: Code },
    { id: "tradeoffs", label: "Trade-offs", icon: Scale },
    { id: "pitfalls", label: "Pitfalls", icon: AlertTriangle },
    { id: "expectations", label: "Expectations", icon: Target },
    { id: "realworld", label: "Real World", icon: Building },
  ];

  const statusOptions: { value: ProgressStatus; label: string; icon: typeof CheckCircle2; color: string }[] = [
    { value: "NOT_STARTED", label: "Not Started", icon: Clock, color: "text-gray-400" },
    { value: "IN_PROGRESS", label: "In Progress", icon: RotateCcw, color: "text-amber-400" },
    { value: "COMPLETED", label: "Completed", icon: CheckCircle2, color: "text-emerald-400" },
    { value: "NEEDS_REVIEW", label: "Needs Review", icon: AlertTriangle, color: "text-orange-400" },
  ];

  return (
    <>
      <Navbar />
      <main className="mx-auto max-w-5xl px-4 py-8 sm:px-6 lg:px-8">
        {/* Header */}
        <button onClick={() => router.back()} className="btn-ghost mb-4 gap-2 text-sm text-gray-400">
          <ArrowLeft size={16} />
          Back to Questions
        </button>

        <div className="card mb-6">
          <div className="flex flex-wrap items-center gap-2 mb-3">
            <DifficultyBadge difficulty={question.difficulty} />
            <span className="badge bg-gray-100 dark:bg-gray-800 theme-text-secondary ring-1 ring-gray-300 dark:ring-gray-700">
              {question.categoryName}
            </span>
            <span className="badge bg-brand-500/10 text-brand-600 dark:text-brand-400 ring-1 ring-brand-500/20">
              {question.targetRole === "BOTH" ? "All Levels" : question.targetRole}
            </span>
          </div>

          <h1 className="text-2xl font-bold theme-text">{question.title}</h1>
          <p className="mt-3 theme-text-secondary leading-relaxed">{question.content}</p>

          {question.tags && question.tags.length > 0 && (
            <div className="mt-4 flex flex-wrap gap-2">
              {question.tags.map((tag) => (
                <span key={tag} className="rounded-md bg-gray-100 dark:bg-gray-800/80 px-2 py-1 text-xs theme-text-secondary">
                  {tag}
                </span>
              ))}
            </div>
          )}
        </div>

        {/* AI Mentor Quick Links */}
        {user && (
          <div className="card mb-6 bg-gradient-to-r from-brand-50 to-purple-50 dark:from-brand-950/50 dark:to-purple-950/30 border-brand-500/20">
            <h3 className="text-sm font-semibold text-brand-600 dark:text-brand-400 mb-3">AI Mentor</h3>
            <div className="flex flex-wrap gap-2">
              <Link
                href={`/chat?questionId=${id}&mode=EXPLAIN`}
                className="btn-secondary text-sm gap-1.5"
              >
                <MessageSquare size={14} />
                Explain This Topic
              </Link>
              <Link
                href={`/chat?questionId=${id}&mode=INTERVIEW`}
                className="btn-secondary text-sm gap-1.5"
              >
                <Target size={14} />
                Mock Interview
              </Link>
              <Link
                href={`/chat?questionId=${id}&mode=REVIEW`}
                className="btn-secondary text-sm gap-1.5"
              >
                <CheckCircle2 size={14} />
                Review My Answer
              </Link>
            </div>
          </div>
        )}

        {/* Answer Content */}
        {content && (
          <div className="mb-6">
            {/* Tabs */}
            <div className="flex overflow-x-auto gap-1 mb-4 border-b theme-border pb-px">
              {tabs.map((tab) => (
                <button
                  key={tab.id}
                  onClick={() => setActiveTab(tab.id)}
                  className={`flex items-center gap-1.5 whitespace-nowrap rounded-t-lg px-4 py-2.5 text-sm font-medium transition-all ${
                    activeTab === tab.id
                      ? "bg-brand-500/10 text-brand-600 dark:text-brand-400 border-b-2 border-brand-500"
                      : "theme-text-muted hover:theme-text-secondary hover:bg-gray-100 dark:hover:bg-gray-800/30"
                  }`}
                >
                  <tab.icon size={14} />
                  {tab.label}
                </button>
              ))}
            </div>

            {/* Tab Content */}
            <div className="card prose dark:prose-invert max-w-none">
              {activeTab === "explanation" && (
                <ReactMarkdown>{content.explanation || "No explanation available yet."}</ReactMarkdown>
              )}
              {activeTab === "code" && (
                <div>
                  <pre className="overflow-x-auto"><code>{content.codeExample || "No code example available yet."}</code></pre>
                </div>
              )}
              {activeTab === "tradeoffs" && (
                <ReactMarkdown>{content.tradeoffs || "No trade-offs analysis available yet."}</ReactMarkdown>
              )}
              {activeTab === "pitfalls" && (
                <ReactMarkdown>{content.pitfalls || "No pitfalls documented yet."}</ReactMarkdown>
              )}
              {activeTab === "expectations" && (
                <div className="space-y-6">
                  <div>
                    <h3 className="text-lg font-semibold text-emerald-600 dark:text-emerald-400 mb-2">Senior Engineer Expectations</h3>
                    <ReactMarkdown>{content.seniorExpectation || "Not available."}</ReactMarkdown>
                  </div>
                  <div className="border-t theme-border pt-6">
                    <h3 className="text-lg font-semibold text-purple-600 dark:text-purple-400 mb-2">Staff Engineer Expectations</h3>
                    <ReactMarkdown>{content.staffExpectation || "Not available."}</ReactMarkdown>
                  </div>
                </div>
              )}
              {activeTab === "realworld" && (
                <ReactMarkdown>{content.realWorldScenario || "No real-world scenario available yet."}</ReactMarkdown>
              )}
            </div>
          </div>
        )}

        {/* Progress Tracking */}
        {user && (
          <div className="card">
            <h3 className="text-sm font-semibold theme-text-secondary mb-4">Track Your Progress</h3>
            <div className="flex flex-wrap items-end gap-4">
              <div>
                <label className="mb-1.5 block text-xs theme-text-muted">Status</label>
                <div className="flex gap-2">
                  {statusOptions.map((opt) => (
                    <button
                      key={opt.value}
                      onClick={() => setStatus(opt.value)}
                      className={`flex items-center gap-1.5 rounded-lg border px-3 py-2 text-xs font-medium transition-all ${
                        status === opt.value
                          ? `border-brand-500/50 bg-brand-500/10 ${opt.color}`
                          : "theme-border theme-text-muted hover:border-gray-400 dark:hover:border-gray-600"
                      }`}
                    >
                      <opt.icon size={12} />
                      {opt.label}
                    </button>
                  ))}
                </div>
              </div>

              <div>
                <label className="mb-1.5 block text-xs theme-text-muted">Confidence (0-5)</label>
                <div className="flex gap-1">
                  {[0, 1, 2, 3, 4, 5].map((n) => (
                    <button
                      key={n}
                      onClick={() => setConfidence(n)}
                      className={`h-8 w-8 rounded-lg border text-xs font-medium transition-all ${
                        confidence === n
                          ? "border-brand-500 bg-brand-500/20 text-brand-600 dark:text-brand-400"
                          : "theme-border theme-text-muted hover:border-gray-400 dark:hover:border-gray-600"
                      }`}
                    >
                      {n}
                    </button>
                  ))}
                </div>
              </div>

              <button onClick={handleSaveProgress} disabled={saving} className="btn-primary text-sm gap-1.5">
                <Save size={14} />
                {saving ? "Saving..." : "Save Progress"}
              </button>
            </div>
          </div>
        )}
      </main>
    </>
  );
}
