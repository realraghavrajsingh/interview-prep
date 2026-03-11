"use client";

import { useEffect, useState, useRef, Suspense } from "react";
import { useSearchParams, useRouter } from "next/navigation";
import { useAuth } from "@/lib/auth-context";
import { api } from "@/lib/api";
import type { Question, Category, ChatMode, ChatMessage } from "@/lib/types";
import Navbar from "@/components/Navbar";
import LoadingSpinner from "@/components/LoadingSpinner";
import ReactMarkdown from "react-markdown";
import {
  Send, Bot, User, BookOpen, Target, CheckCircle2,
  MessageSquare, Sparkles, RotateCcw,
} from "lucide-react";

function ChatContent() {
  const searchParams = useSearchParams();
  const router = useRouter();
  const { user, loading: authLoading } = useAuth();

  const [categories, setCategories] = useState<Category[]>([]);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [selectedQuestion, setSelectedQuestion] = useState<Question | null>(null);
  const [selectedCategory, setSelectedCategory] = useState<number | undefined>();
  const [mode, setMode] = useState<ChatMode>(
    (searchParams.get("mode") as ChatMode) || "EXPLAIN"
  );
  const [messages, setMessages] = useState<ChatMessage[]>([]);
  const [input, setInput] = useState("");
  const [sessionId, setSessionId] = useState<number | undefined>();
  const [loading, setLoading] = useState(false);
  const [questionLoading, setQuestionLoading] = useState(false);

  const messagesEndRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!authLoading && !user) {
      router.push("/auth");
    }
  }, [user, authLoading, router]);

  useEffect(() => {
    api.categories.list().then(setCategories).catch(console.error);
  }, []);

  useEffect(() => {
    setQuestionLoading(true);
    const preselectedId = searchParams.get("questionId");

    const loadQuestions = async () => {
      try {
        const res = await api.questions.list({ categoryId: selectedCategory, size: 50 });
        let questionsList = res.content;

        if (preselectedId) {
          const found = questionsList.find(q => q.id === Number(preselectedId));
          if (found) {
            setSelectedQuestion(found);
          } else {
            const q = await api.questions.get(Number(preselectedId));
            questionsList = [q, ...questionsList];
            setSelectedQuestion(q);
          }
        }

        setQuestions(questionsList);
      } catch (err) {
        console.error(err);
      } finally {
        setQuestionLoading(false);
      }
    };

    loadQuestions();
  }, [selectedCategory, searchParams]);

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: "smooth" });
  }, [messages]);

  const handleSend = async (directMessage?: string) => {
    const msg = directMessage || input.trim();
    if (!msg || !selectedQuestion || loading) return;

    const userMessage = msg;
    setInput("");
    setMessages((prev) => [...prev, { role: "user", content: userMessage, timestamp: new Date().toISOString() }]);
    setLoading(true);

    try {
      const res = await api.chat.send({
        questionId: selectedQuestion.id,
        mode,
        message: userMessage,
        sessionId,
      });
      setSessionId(res.sessionId);
      setMessages((prev) => [
        ...prev,
        { role: "assistant", content: res.reply, timestamp: new Date().toISOString() },
      ]);
    } catch (err) {
      setMessages((prev) => [
        ...prev,
        { role: "assistant", content: "Sorry, I encountered an error. Please try again.", timestamp: new Date().toISOString() },
      ]);
    } finally {
      setLoading(false);
    }
  };

  const handleNewChat = () => {
    setMessages([]);
    setSessionId(undefined);
  };

  const modeConfig = {
    EXPLAIN: { label: "Explain", icon: BookOpen, color: "brand", desc: "Get deep explanations tailored to your level" },
    INTERVIEW: { label: "Mock Interview", icon: Target, color: "purple", desc: "Practice with a simulated interviewer" },
    REVIEW: { label: "Review Answer", icon: CheckCircle2, color: "emerald", desc: "Get feedback on your written answers" },
  };

  return (
    <main className="mx-auto max-w-6xl px-4 py-6 sm:px-6 lg:px-8 h-[calc(100vh-4rem)] flex flex-col">
      <div className="flex gap-6 flex-1 min-h-0">
        {/* Left Panel - Setup */}
        <div className="w-80 flex-shrink-0 flex flex-col gap-4 overflow-y-auto">
          <div className="card">
            <h3 className="text-sm font-semibold theme-text-secondary mb-3">AI Mentor Mode</h3>
            <div className="space-y-2">
              {(Object.entries(modeConfig) as [ChatMode, typeof modeConfig.EXPLAIN][]).map(([key, cfg]) => (
                <button
                  key={key}
                  onClick={() => { setMode(key); handleNewChat(); }}
                  className={`w-full flex items-start gap-3 rounded-lg border p-3 text-left transition-all ${
                    mode === key
                      ? `border-${cfg.color}-500/50 bg-${cfg.color}-500/10`
                      : "border-gray-200 dark:border-gray-800 hover:border-gray-300 dark:hover:border-gray-700"
                  }`}
                >
                  <cfg.icon size={18} className={mode === key ? `text-${cfg.color}-400` : "text-gray-500"} />
                  <div>
                    <div className={`text-sm font-medium ${mode === key ? "theme-text" : "theme-text-secondary"}`}>
                      {cfg.label}
                    </div>
                    <div className="text-xs theme-text-muted mt-0.5">{cfg.desc}</div>
                  </div>
                </button>
              ))}
            </div>
          </div>

          <div className="card flex-1 min-h-0 flex flex-col">
            <h3 className="text-sm font-semibold theme-text-secondary mb-3">Select Question</h3>
            <select
              className="input text-sm mb-3"
              value={selectedCategory ?? ""}
              onChange={(e) => setSelectedCategory(e.target.value ? Number(e.target.value) : undefined)}
            >
              <option value="">All Categories</option>
              {categories.map((c) => (
                <option key={c.id} value={c.id}>{c.name}</option>
              ))}
            </select>

            <div className="flex-1 overflow-y-auto space-y-1.5 min-h-0">
              {questionLoading ? (
                <LoadingSpinner className="mt-4" />
              ) : (
                questions.map((q) => (
                  <button
                    key={q.id}
                    onClick={() => { setSelectedQuestion(q); handleNewChat(); }}
                    className={`w-full text-left rounded-lg border p-2.5 text-xs transition-all ${
                      selectedQuestion?.id === q.id
                        ? "border-brand-500/50 bg-brand-500/10 text-brand-500 dark:text-brand-300"
                        : "border-transparent theme-text-secondary hover:bg-gray-100 dark:hover:bg-gray-800/50"
                    }`}
                  >
                    <div className="font-medium line-clamp-2">{q.title}</div>
                    <div className="mt-1 flex items-center gap-2 theme-text-muted">
                      <span>{q.difficulty}</span>
                      <span>&middot;</span>
                      <span>{q.categoryName}</span>
                    </div>
                  </button>
                ))
              )}
            </div>
          </div>
        </div>

        {/* Right Panel - Chat */}
        <div className="flex-1 flex flex-col min-h-0">
          {!selectedQuestion ? (
            <div className="flex-1 flex items-center justify-center">
              <div className="text-center">
                <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-brand-500/10">
                  <Sparkles size={32} className="text-brand-400" />
                </div>
                <h2 className="text-xl font-semibold theme-text">Select a Question</h2>
                <p className="mt-2 text-sm theme-text-secondary max-w-sm">
                  Choose a question from the sidebar to start a conversation with your AI mentor
                </p>
              </div>
            </div>
          ) : (
            <>
              {/* Chat Header */}
              <div className="card mb-3 flex items-center justify-between py-3">
                <div className="flex-1 min-w-0">
                  <div className="text-xs theme-text-muted mb-0.5">
                    {modeConfig[mode].label} &middot; {selectedQuestion.categoryName}
                  </div>
                  <div className="text-sm font-medium theme-text truncate">
                    {selectedQuestion.title}
                  </div>
                </div>
                <button onClick={handleNewChat} className="btn-ghost text-xs gap-1 ml-3">
                  <RotateCcw size={12} />
                  New Chat
                </button>
              </div>

              {/* Messages */}
              <div className="flex-1 overflow-y-auto space-y-4 mb-3 min-h-0">
                {messages.length === 0 && (
                  <div className="flex items-center justify-center h-full">
                    <div className="text-center max-w-md">
                      <MessageSquare size={32} className="mx-auto mb-3 theme-text-muted" />
                      <p className="text-sm theme-text-muted mb-5">
                        {mode === "EXPLAIN" && "Get a detailed explanation of this topic tailored to your level."}
                        {mode === "INTERVIEW" && "Practice answering this question in a simulated interview."}
                        {mode === "REVIEW" && "Paste your answer below and the AI will review it."}
                      </p>
                      {mode === "EXPLAIN" && (
                        <div className="flex flex-col gap-2">
                          <button
                            onClick={() => handleSend("Explain this topic in depth with examples and best practices")}
                            className="btn-primary text-sm gap-2 w-full justify-center"
                            disabled={loading}
                          >
                            <Sparkles size={14} />
                            Explain This Topic
                          </button>
                          <button
                            onClick={() => handleSend("Give me a concise summary of the key points I need to know for an interview")}
                            className="btn-secondary text-sm gap-2 w-full justify-center"
                            disabled={loading}
                          >
                            <BookOpen size={14} />
                            Quick Summary
                          </button>
                        </div>
                      )}
                      {mode === "INTERVIEW" && (
                        <button
                          onClick={() => handleSend("Start the mock interview")}
                          className="btn-primary text-sm gap-2 w-full justify-center"
                          disabled={loading}
                        >
                          <Target size={14} />
                          Start Mock Interview
                        </button>
                      )}
                      {mode === "REVIEW" && (
                        <p className="text-xs theme-text-muted">Type or paste your answer below and press Send</p>
                      )}
                    </div>
                  </div>
                )}

                {messages.map((msg, i) => (
                  <div
                    key={i}
                    className={`flex gap-3 ${msg.role === "user" ? "justify-end" : "justify-start"}`}
                  >
                    {msg.role === "assistant" && (
                      <div className="flex-shrink-0 h-8 w-8 rounded-lg bg-brand-500/10 flex items-center justify-center">
                        <Bot size={16} className="text-brand-400" />
                      </div>
                    )}
                    <div
                      className={`max-w-[80%] rounded-xl px-4 py-3 text-sm ${
                        msg.role === "user"
                          ? "bg-brand-600 text-white"
                          : "bg-gray-100 dark:bg-gray-800/80 theme-text"
                      }`}
                    >
                      {msg.role === "assistant" ? (
                        <div className="prose dark:prose-invert prose-sm max-w-none">
                          <ReactMarkdown>{msg.content}</ReactMarkdown>
                        </div>
                      ) : (
                        <p className="whitespace-pre-wrap">{msg.content}</p>
                      )}
                    </div>
                    {msg.role === "user" && (
                      <div className="flex-shrink-0 h-8 w-8 rounded-lg bg-gray-200 dark:bg-gray-800 flex items-center justify-center">
                        <User size={16} className="theme-text-secondary" />
                      </div>
                    )}
                  </div>
                ))}

                {loading && (
                  <div className="flex gap-3">
                    <div className="flex-shrink-0 h-8 w-8 rounded-lg bg-brand-500/10 flex items-center justify-center">
                      <Bot size={16} className="text-brand-400" />
                    </div>
                    <div className="bg-gray-100 dark:bg-gray-800/80 rounded-xl px-4 py-3">
                      <div className="flex gap-1">
                        <div className="h-2 w-2 rounded-full bg-gray-500 animate-bounce" style={{ animationDelay: "0ms" }} />
                        <div className="h-2 w-2 rounded-full bg-gray-500 animate-bounce" style={{ animationDelay: "150ms" }} />
                        <div className="h-2 w-2 rounded-full bg-gray-500 animate-bounce" style={{ animationDelay: "300ms" }} />
                      </div>
                    </div>
                  </div>
                )}

                <div ref={messagesEndRef} />
              </div>

              {/* Input */}
              <div className="flex gap-2">
                <input
                  type="text"
                  className="input flex-1"
                  placeholder={
                    mode === "EXPLAIN" ? "Ask about this topic..."
                    : mode === "INTERVIEW" ? "Type your answer..."
                    : "Paste your answer for review..."
                  }
                  value={input}
                  onChange={(e) => setInput(e.target.value)}
                  onKeyDown={(e) => e.key === "Enter" && !e.shiftKey && handleSend()}
                  disabled={loading}
                />
                <button
                  onClick={handleSend}
                  disabled={loading || !input.trim()}
                  className="btn-primary px-4"
                >
                  <Send size={16} />
                </button>
              </div>
            </>
          )}
        </div>
      </div>
    </main>
  );
}

export default function ChatPage() {
  return (
    <>
      <Navbar />
      <Suspense fallback={<LoadingSpinner className="mt-32" />}>
        <ChatContent />
      </Suspense>
    </>
  );
}
