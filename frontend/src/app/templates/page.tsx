"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { useAuth } from "@/lib/auth-context";
import { api } from "@/lib/api";
import type { PromptTemplate } from "@/lib/types";
import Navbar from "@/components/Navbar";
import LoadingSpinner from "@/components/LoadingSpinner";
import {
  BookOpen, Target, CheckCircle2, Sparkles, Lock,
  Send, Copy, ArrowRight, Filter,
} from "lucide-react";

const modeIcons = { EXPLAIN: BookOpen, INTERVIEW: Target, REVIEW: CheckCircle2 };
const categoryLabels: Record<string, string> = {
  explanation: "Explanations", interview: "Mock Interviews",
  review: "Answer Reviews", specialized: "Specialized",
};

export default function TemplatesPage() {
  const { user } = useAuth();
  const router = useRouter();
  const [templates, setTemplates] = useState<PromptTemplate[]>([]);
  const [loading, setLoading] = useState(true);
  const [activeCategory, setActiveCategory] = useState<string | null>(null);
  const [selectedTemplate, setSelectedTemplate] = useState<PromptTemplate | null>(null);
  const [variables, setVariables] = useState<Record<string, string>>({});
  const [rendered, setRendered] = useState<{ systemPrompt: string; userPrompt: string } | null>(null);
  const [rendering, setRendering] = useState(false);

  useEffect(() => {
    api.templates.list(activeCategory ? { category: activeCategory } : undefined)
      .then(setTemplates).catch(console.error).finally(() => setLoading(false));
  }, [activeCategory]);

  const handleSelect = (t: PromptTemplate) => {
    setSelectedTemplate(t);
    setRendered(null);
    const vars: Record<string, string> = {};
    t.variables.forEach((v) => {
      if (v === "role") vars[v] = user?.role || "SENIOR";
      else vars[v] = "";
    });
    setVariables(vars);
  };

  const handleRender = async () => {
    if (!selectedTemplate || !user) return;
    setRendering(true);
    try {
      const result = await api.templates.render(selectedTemplate.slug, variables);
      setRendered(result);
    } catch (e: unknown) {
      alert(e instanceof Error ? e.message : "Failed to render template");
    } finally { setRendering(false); }
  };

  const copyToClipboard = (text: string) => {
    navigator.clipboard.writeText(text);
  };

  const useInChat = () => {
    if (rendered) {
      const msg = encodeURIComponent(rendered.userPrompt);
      router.push(`/chat?prefill=${msg}`);
    }
  };

  const categories = Array.from(new Set(templates.map((t) => t.category)));

  if (loading) return <><Navbar /><LoadingSpinner className="mt-32" /></>;

  return (
    <>
      <Navbar />
      <main className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <div className="mb-8">
          <h1 className="text-3xl font-bold theme-text">Prompt Templates</h1>
          <p className="mt-1 theme-text-secondary">
            Ready-made ChatGPT prompt templates designed for interview preparation
          </p>
        </div>

        {/* Category Filter */}
        <div className="flex gap-2 mb-6 flex-wrap">
          <button
            onClick={() => { setActiveCategory(null); setSelectedTemplate(null); }}
            className={`badge px-3 py-1.5 text-sm cursor-pointer transition-all ${
              !activeCategory ? "bg-brand-500/20 text-brand-400 ring-1 ring-brand-500/30" : "bg-gray-200 dark:bg-gray-800 theme-text-secondary hover:theme-text"
            }`}
          >
            All
          </button>
          {Object.entries(categoryLabels).map(([key, label]) => (
            <button
              key={key}
              onClick={() => { setActiveCategory(key); setSelectedTemplate(null); }}
              className={`badge px-3 py-1.5 text-sm cursor-pointer transition-all ${
                activeCategory === key ? "bg-brand-500/20 text-brand-400 ring-1 ring-brand-500/30" : "bg-gray-200 dark:bg-gray-800 theme-text-secondary hover:theme-text"
              }`}
            >
              {label}
            </button>
          ))}
        </div>

        <div className="flex gap-6">
          {/* Template List */}
          <div className="w-96 flex-shrink-0 space-y-2 overflow-y-auto max-h-[calc(100vh-14rem)]">
            {templates.map((t) => {
              const ModeIcon = modeIcons[t.mode as keyof typeof modeIcons] || Sparkles;
              return (
                <button
                  key={t.id}
                  onClick={() => handleSelect(t)}
                  className={`w-full text-left card p-4 transition-all ${
                    selectedTemplate?.id === t.id
                      ? "border-brand-500/50 bg-brand-500/5"
                      : "hover:border-gray-700"
                  }`}
                >
                  <div className="flex items-start gap-3">
                    <div className="mt-0.5 rounded-lg bg-gray-200 dark:bg-gray-800 p-2">
                      <ModeIcon size={14} className="text-brand-400" />
                    </div>
                    <div className="flex-1 min-w-0">
                      <div className="flex items-center gap-2">
                        <span className="font-medium theme-text text-sm truncate">{t.name}</span>
                        {t.isPremium && <Lock size={12} className="text-amber-400 flex-shrink-0" />}
                      </div>
                      <p className="text-xs theme-text-muted mt-0.5 line-clamp-2">{t.description}</p>
                      <div className="flex items-center gap-2 mt-2">
                        <span className="text-[10px] theme-text-muted uppercase">{t.mode}</span>
                        <span className="theme-text-muted">&middot;</span>
                        <span className="text-[10px] theme-text-muted">{t.targetRole}</span>
                      </div>
                    </div>
                  </div>
                </button>
              );
            })}
          </div>

          {/* Template Detail / Builder */}
          <div className="flex-1">
            {!selectedTemplate ? (
              <div className="flex items-center justify-center h-96">
                <div className="text-center">
                  <Filter size={40} className="mx-auto text-gray-700 mb-3" />
                  <h2 className="text-lg font-semibold theme-text-secondary">Select a Template</h2>
                  <p className="text-sm theme-text-muted mt-1">Choose a template to customize and use</p>
                </div>
              </div>
            ) : (
              <div className="space-y-4">
                <div className="card">
                  <div className="flex items-center gap-2 mb-2">
                    <h2 className="text-xl font-bold theme-text">{selectedTemplate.name}</h2>
                    {selectedTemplate.isPremium && (
                      <span className="badge bg-amber-500/10 text-amber-400 ring-1 ring-amber-500/20">Pro</span>
                    )}
                  </div>
                  <p className="text-sm theme-text-secondary">{selectedTemplate.description}</p>
                </div>

                {/* Variable Inputs */}
                <div className="card">
                  <h3 className="text-sm font-semibold theme-text-secondary mb-4">Customize Your Prompt</h3>
                  <div className="space-y-3">
                    {selectedTemplate.variables.map((v) => (
                      <div key={v}>
                        <label className="mb-1 block text-xs font-medium theme-text-secondary capitalize">
                          {v.replace(/_/g, " ")}
                        </label>
                        {v === "role" ? (
                          <select
                            className="input"
                            value={variables[v] || ""}
                            onChange={(e) => setVariables({ ...variables, [v]: e.target.value })}
                          >
                            <option value="Senior Software Engineer">Senior Software Engineer</option>
                            <option value="Staff Software Engineer">Staff Software Engineer</option>
                          </select>
                        ) : (
                          <input
                            type="text"
                            className="input"
                            placeholder={`Enter ${v.replace(/_/g, " ")}...`}
                            value={variables[v] || ""}
                            onChange={(e) => setVariables({ ...variables, [v]: e.target.value })}
                          />
                        )}
                      </div>
                    ))}
                  </div>
                  <button
                    onClick={handleRender}
                    disabled={rendering || !user || Object.values(variables).some((v) => !v.trim())}
                    className="btn-primary mt-4 w-full gap-2"
                  >
                    {rendering ? "Generating..." : "Generate Prompt"}
                    <Sparkles size={14} />
                  </button>
                  {!user && (
                    <p className="text-xs theme-text-muted mt-2 text-center">Sign in to generate prompts</p>
                  )}
                </div>

                {/* Rendered Output */}
                {rendered && (
                  <div className="space-y-4">
                    <div className="card">
                      <div className="flex items-center justify-between mb-3">
                        <h3 className="text-sm font-semibold text-brand-400">System Prompt (for ChatGPT Custom Instructions)</h3>
                        <button onClick={() => copyToClipboard(rendered.systemPrompt)} className="btn-ghost text-xs gap-1">
                          <Copy size={12} /> Copy
                        </button>
                      </div>
                      <pre className="whitespace-pre-wrap text-xs theme-text-secondary bg-gray-100 dark:bg-gray-800/50 rounded-lg p-4 max-h-64 overflow-y-auto">
                        {rendered.systemPrompt}
                      </pre>
                    </div>

                    <div className="card">
                      <div className="flex items-center justify-between mb-3">
                        <h3 className="text-sm font-semibold text-purple-600 dark:text-purple-400">User Prompt (paste into ChatGPT)</h3>
                        <button onClick={() => copyToClipboard(rendered.userPrompt)} className="btn-ghost text-xs gap-1">
                          <Copy size={12} /> Copy
                        </button>
                      </div>
                      <pre className="whitespace-pre-wrap text-xs theme-text-secondary bg-gray-100 dark:bg-gray-800/50 rounded-lg p-4">
                        {rendered.userPrompt}
                      </pre>
                    </div>

                    <div className="flex gap-3">
                      <button onClick={useInChat} className="btn-primary gap-2 flex-1">
                        <Send size={14} /> Use in AI Mentor
                      </button>
                      <button
                        onClick={() => copyToClipboard(rendered.systemPrompt + "\n\n---\n\n" + rendered.userPrompt)}
                        className="btn-secondary gap-2 flex-1"
                      >
                        <Copy size={14} /> Copy Both
                      </button>
                    </div>
                  </div>
                )}
              </div>
            )}
          </div>
        </div>
      </main>
    </>
  );
}
