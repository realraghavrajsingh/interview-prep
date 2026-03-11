"use client";

import Link from "next/link";
import { useAuth } from "@/lib/auth-context";
import { useTheme } from "@/lib/theme-context";
import { redirect } from "next/navigation";
import {
  BookOpen, Brain, Code2, Database, Globe, MessageSquare,
  Cpu, ArrowRight, Shield, Zap, Sun, Moon,
} from "lucide-react";

export default function Home() {
  const { user, loading } = useAuth();
  const { theme, toggleTheme } = useTheme();

  if (!loading && user) redirect("/dashboard");

  const features = [
    { icon: Code2, title: "Java & Spring Boot", desc: "Deep-dive into JVM internals, concurrency, auto-configuration, and production patterns" },
    { icon: Globe, title: "Distributed Systems", desc: "CAP theorem, consensus algorithms, replication, and fault tolerance strategies" },
    { icon: Database, title: "Databases & Kafka", desc: "Query optimization, sharding, event streaming, and exactly-once semantics" },
    { icon: Cpu, title: "System Design", desc: "Large-scale architecture, capacity planning, and real-world design problems" },
    { icon: Brain, title: "AI-Powered Mentor", desc: "ChatGPT-powered explanations, mock interviews, and answer reviews" },
    { icon: Shield, title: "Role-Based Content", desc: "Tailored for Senior and Staff engineer bar expectations" },
  ];

  return (
    <div className="min-h-screen">
      <div className="relative overflow-hidden">
        <div className="absolute inset-0 bg-gradient-to-br from-brand-950/50 via-transparent to-purple-950/30 dark:from-brand-950/50 dark:via-gray-950 dark:to-purple-950/30" />
        <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top,_var(--tw-gradient-stops))] from-brand-600/10 via-transparent to-transparent" />

        {/* Theme toggle for landing (no navbar here) */}
        <div className="absolute right-6 top-6 z-10">
          <button
            onClick={toggleTheme}
            className="relative flex h-10 w-10 items-center justify-center rounded-xl border theme-border bg-white/80 dark:bg-gray-800/80 backdrop-blur-sm transition-all hover:scale-105"
            title={`Switch to ${theme === "dark" ? "light" : "dark"} mode`}
          >
            <Sun size={18} className={`absolute transition-all duration-300 ${theme === "light" ? "rotate-0 scale-100 text-amber-500" : "rotate-90 scale-0"}`} />
            <Moon size={18} className={`absolute transition-all duration-300 ${theme === "dark" ? "rotate-0 scale-100 text-blue-400" : "-rotate-90 scale-0"}`} />
          </button>
        </div>

        <div className="relative mx-auto max-w-7xl px-4 py-24 sm:px-6 lg:px-8">
          <div className="text-center">
            <div className="mb-6 inline-flex items-center gap-2 rounded-full border border-brand-500/20 bg-brand-500/10 px-4 py-1.5 text-sm text-brand-600 dark:text-brand-400">
              <Zap size={14} />
              AI-Powered Interview Preparation
            </div>

            <h1 className="text-5xl font-extrabold tracking-tight sm:text-7xl">
              <span className="theme-text">Ace Your</span>
              <br />
              <span className="text-gradient">Senior & Staff</span>
              <br />
              <span className="theme-text">Engineering Interview</span>
            </h1>

            <p className="mx-auto mt-6 max-w-2xl text-lg theme-text-secondary">
              Master Java, Spring Boot, Microservices, Distributed Systems, Kafka,
              Databases, and System Design with structured knowledge and an AI mentor
              that adapts to your target role.
            </p>

            <div className="mt-10 flex flex-col items-center gap-4 sm:flex-row sm:justify-center">
              <Link href="/auth" className="btn-primary gap-2 px-8 py-3 text-lg">
                Get Started
                <ArrowRight size={20} />
              </Link>
              <Link href="/questions" className="btn-secondary gap-2 px-8 py-3 text-lg">
                <BookOpen size={20} />
                Browse Questions
              </Link>
              <Link href="/pricing" className="btn-ghost gap-2 px-8 py-3 text-lg">
                View Pricing
              </Link>
            </div>
          </div>

          <div className="mt-24 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
            {features.map((f) => (
              <div key={f.title} className="card group hover:border-brand-500/30 transition-all">
                <div className="mb-4 inline-flex rounded-lg bg-brand-500/10 p-3 text-brand-600 dark:text-brand-400 transition-colors group-hover:bg-brand-500/20">
                  <f.icon size={24} />
                </div>
                <h3 className="text-lg font-semibold theme-text">{f.title}</h3>
                <p className="mt-2 text-sm theme-text-secondary">{f.desc}</p>
              </div>
            ))}
          </div>
        </div>
      </div>

      <footer className="border-t py-8 text-center text-sm theme-text-muted" style={{ borderColor: "var(--border)" }}>
        Interview Prep Platform &mdash; Built for Senior & Staff Engineers
      </footer>
    </div>
  );
}
