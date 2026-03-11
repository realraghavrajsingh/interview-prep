"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import { useAuth } from "@/lib/auth-context";
import { useTheme } from "@/lib/theme-context";
import { api } from "@/lib/api";
import { BookOpen, Mail, Lock, User, ArrowRight, Sun, Moon } from "lucide-react";

export default function AuthPage() {
  const [isLogin, setIsLogin] = useState(true);
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [role, setRole] = useState<"SENIOR" | "STAFF" | "QA" | "DEVOPS" | "ARCHITECT">("SENIOR");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  const { login } = useAuth();
  const { theme, toggleTheme } = useTheme();
  const router = useRouter();

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError("");
    setLoading(true);

    try {
      const user = isLogin
        ? await api.auth.login({ email, password })
        : await api.auth.register({ name, email, password, role });
      login(user);
      router.push("/dashboard");
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : "Something went wrong");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="flex min-h-screen items-center justify-center px-4">
      <div className="absolute inset-0 bg-gradient-to-br from-brand-950/30 via-transparent to-purple-950/20 dark:from-brand-950/30 dark:via-gray-950 dark:to-purple-950/20" />

      {/* Theme toggle */}
      <div className="absolute right-6 top-6 z-10">
        <button
          onClick={toggleTheme}
          className="relative flex h-10 w-10 items-center justify-center rounded-xl border theme-border bg-white/80 dark:bg-gray-800/80 backdrop-blur-sm transition-all hover:scale-105"
        >
          <Sun size={18} className={`absolute transition-all duration-300 ${theme === "light" ? "rotate-0 scale-100 text-amber-500" : "rotate-90 scale-0"}`} />
          <Moon size={18} className={`absolute transition-all duration-300 ${theme === "dark" ? "rotate-0 scale-100 text-blue-400" : "-rotate-90 scale-0"}`} />
        </button>
      </div>

      <div className="relative w-full max-w-md">
        <div className="mb-8 text-center">
          <div className="mx-auto mb-4 flex h-12 w-12 items-center justify-center rounded-xl bg-brand-600">
            <BookOpen size={24} className="text-white" />
          </div>
          <h1 className="text-2xl font-bold theme-text">
            {isLogin ? "Welcome Back" : "Create Account"}
          </h1>
          <p className="mt-2 theme-text-secondary">
            {isLogin ? "Sign in to continue your preparation" : "Start your interview preparation journey"}
          </p>
        </div>

        <div className="card">
          {error && (
            <div className="mb-4 rounded-lg bg-red-500/10 px-4 py-3 text-sm text-red-500 dark:text-red-400 ring-1 ring-red-500/20">
              {error}
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-4">
            {!isLogin && (
              <div>
                <label className="mb-1.5 block text-sm font-medium theme-text-secondary">Name</label>
                <div className="relative">
                  <User size={16} className="absolute left-3 top-1/2 -translate-y-1/2 theme-text-muted" />
                  <input
                    type="text"
                    className="input pl-10"
                    placeholder="Your full name"
                    value={name}
                    onChange={(e) => setName(e.target.value)}
                    required={!isLogin}
                  />
                </div>
              </div>
            )}

            <div>
              <label className="mb-1.5 block text-sm font-medium theme-text-secondary">Email</label>
              <div className="relative">
                <Mail size={16} className="absolute left-3 top-1/2 -translate-y-1/2 theme-text-muted" />
                <input
                  type="email"
                  className="input pl-10"
                  placeholder="you@example.com"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                />
              </div>
            </div>

            <div>
              <label className="mb-1.5 block text-sm font-medium theme-text-secondary">Password</label>
              <div className="relative">
                <Lock size={16} className="absolute left-3 top-1/2 -translate-y-1/2 theme-text-muted" />
                <input
                  type="password"
                  className="input pl-10"
                  placeholder="Min. 8 characters"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  required
                  minLength={8}
                />
              </div>
            </div>

            {!isLogin && (
              <div>
                <label className="mb-1.5 block text-sm font-medium theme-text-secondary">Target Role</label>
                <div className="grid grid-cols-3 gap-2">
                  {([
                    { key: "SENIOR" as const, label: "Senior", desc: "IC / Tech Lead" },
                    { key: "STAFF" as const, label: "Staff", desc: "Principal / Staff" },
                    { key: "QA" as const, label: "QA", desc: "Quality Engineer" },
                    { key: "DEVOPS" as const, label: "DevOps", desc: "Platform / SRE" },
                    { key: "ARCHITECT" as const, label: "Architect", desc: "Solutions / Enterprise" },
                  ]).map((r) => (
                    <button
                      key={r.key}
                      type="button"
                      onClick={() => setRole(r.key)}
                      className={`rounded-lg border p-2.5 text-center text-sm font-medium transition-all ${
                        role === r.key
                          ? "border-brand-500 bg-brand-500/10 text-brand-600 dark:text-brand-400"
                          : "theme-border bg-transparent theme-text-secondary hover:border-brand-500/30"
                      }`}
                      style={role !== r.key ? { borderColor: "var(--border)" } : undefined}
                    >
                      <div className="font-semibold text-xs">{r.label}</div>
                      <div className="mt-0.5 text-[10px] opacity-70">{r.desc}</div>
                    </button>
                  ))}
                </div>
              </div>
            )}

            <button type="submit" disabled={loading} className="btn-primary w-full gap-2">
              {loading ? (
                <div className="h-5 w-5 animate-spin rounded-full border-2 border-white/30 border-t-white" />
              ) : (
                <>
                  {isLogin ? "Sign In" : "Create Account"}
                  <ArrowRight size={16} />
                </>
              )}
            </button>
          </form>

          <div className="mt-6 text-center">
            <button
              onClick={() => { setIsLogin(!isLogin); setError(""); }}
              className="text-sm theme-text-muted hover:text-brand-600 dark:hover:text-brand-400 transition-colors"
            >
              {isLogin ? "Don't have an account? Sign up" : "Already have an account? Sign in"}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
