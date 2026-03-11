"use client";

import Link from "next/link";
import { useState, useRef, useEffect } from "react";
import { useAuth } from "@/lib/auth-context";
import { useTheme } from "@/lib/theme-context";
import { useRouter } from "next/navigation";
import type { Role } from "@/lib/types";
import {
  BookOpen, LayoutDashboard, MessageSquare, LogOut, User,
  Sparkles, CreditCard, Settings, Sun, Moon, ChevronDown,
} from "lucide-react";

const ROLE_CONFIG: Record<string, { label: string; color: string; bg: string }> = {
  SENIOR:    { label: "Senior Engineer",    color: "text-brand-600 dark:text-brand-400",   bg: "bg-brand-500/10 ring-brand-500/20" },
  STAFF:     { label: "Staff Engineer",     color: "text-purple-600 dark:text-purple-400", bg: "bg-purple-500/10 ring-purple-500/20" },
  QA:        { label: "QA Engineer",        color: "text-emerald-600 dark:text-emerald-400", bg: "bg-emerald-500/10 ring-emerald-500/20" },
  DEVOPS:    { label: "DevOps Engineer",    color: "text-orange-600 dark:text-orange-400", bg: "bg-orange-500/10 ring-orange-500/20" },
  ARCHITECT: { label: "Architect",          color: "text-rose-600 dark:text-rose-400",     bg: "bg-rose-500/10 ring-rose-500/20" },
  ADMIN:     { label: "Admin",             color: "text-gray-600 dark:text-gray-400",     bg: "bg-gray-500/10 ring-gray-500/20" },
};

const SWITCHABLE_ROLES: Role[] = ["SENIOR", "STAFF", "QA", "DEVOPS", "ARCHITECT"];

export default function Navbar() {
  const { user, logout, switchRole } = useAuth();
  const { theme, toggleTheme } = useTheme();
  const router = useRouter();
  const [roleMenuOpen, setRoleMenuOpen] = useState(false);
  const [switching, setSwitching] = useState(false);
  const menuRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      if (menuRef.current && !menuRef.current.contains(e.target as Node)) {
        setRoleMenuOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const handleLogout = () => {
    logout();
    router.push("/auth");
  };

  const handleSwitchRole = async (role: Role) => {
    if (role === user?.role || switching) return;
    setSwitching(true);
    try {
      await switchRole(role);
      setRoleMenuOpen(false);
      router.refresh();
    } catch (err) {
      console.error("Failed to switch role:", err);
    } finally {
      setSwitching(false);
    }
  };

  if (!user) return null;

  const currentRole = ROLE_CONFIG[user.role] || ROLE_CONFIG.SENIOR;

  return (
    <nav className="sticky top-0 z-50 border-b theme-nav backdrop-blur-xl">
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="flex h-16 items-center justify-between">
          <div className="flex items-center gap-8">
            <Link href="/dashboard" className="flex items-center gap-2">
              <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-brand-600">
                <BookOpen size={18} className="text-white" />
              </div>
              <span className="text-lg font-bold theme-text">InterviewPrep</span>
            </Link>

            <div className="hidden sm:flex items-center gap-1">
              <Link href="/dashboard" className="btn-ghost gap-2 text-sm">
                <LayoutDashboard size={16} />
                Dashboard
              </Link>
              <Link href="/questions" className="btn-ghost gap-2 text-sm">
                <BookOpen size={16} />
                Questions
              </Link>
              <Link href="/chat" className="btn-ghost gap-2 text-sm">
                <MessageSquare size={16} />
                AI Mentor
              </Link>
              <Link href="/templates" className="btn-ghost gap-2 text-sm">
                <Sparkles size={16} />
                Templates
              </Link>
              <Link href="/pricing" className="btn-ghost gap-2 text-sm">
                <CreditCard size={16} />
                Pricing
              </Link>
              <Link href="/admin" className="btn-ghost gap-2 text-sm">
                <Settings size={16} />
                Admin
              </Link>
            </div>
          </div>

          <div className="flex items-center gap-3">
            {/* Role switcher */}
            <div className="relative hidden sm:block" ref={menuRef}>
              <button
                onClick={() => setRoleMenuOpen(!roleMenuOpen)}
                className={`badge ${currentRole.bg} ${currentRole.color} ring-1 flex items-center gap-1.5 cursor-pointer hover:opacity-80 transition-opacity`}
              >
                {currentRole.label}
                <ChevronDown size={12} className={`transition-transform ${roleMenuOpen ? "rotate-180" : ""}`} />
              </button>

              {roleMenuOpen && (
                <div className="absolute right-0 mt-2 w-56 rounded-xl border theme-border shadow-xl theme-card overflow-hidden animate-in fade-in slide-in-from-top-2 duration-200">
                  <div className="px-3 py-2 border-b theme-border">
                    <p className="text-xs font-medium theme-text-muted uppercase tracking-wider">Switch Role</p>
                  </div>
                  {SWITCHABLE_ROLES.map((r) => {
                    const cfg = ROLE_CONFIG[r];
                    const isActive = r === user.role;
                    return (
                      <button
                        key={r}
                        onClick={() => handleSwitchRole(r)}
                        disabled={switching}
                        className={`w-full px-3 py-2.5 text-left text-sm flex items-center justify-between transition-colors ${
                          isActive
                            ? "bg-brand-500/5 font-medium"
                            : "hover:bg-black/5 dark:hover:bg-white/5"
                        }`}
                      >
                        <span className={isActive ? cfg.color : "theme-text-secondary"}>
                          {cfg.label}
                        </span>
                        {isActive && (
                          <span className="text-[10px] font-medium text-brand-500 bg-brand-500/10 px-1.5 py-0.5 rounded">
                            Active
                          </span>
                        )}
                      </button>
                    );
                  })}
                </div>
              )}
            </div>

            <button
              onClick={toggleTheme}
              className="relative flex h-9 w-9 items-center justify-center rounded-lg transition-all hover:bg-black/5 dark:hover:bg-white/10"
              title={`Switch to ${theme === "dark" ? "light" : "dark"} mode`}
            >
              <Sun
                size={18}
                className={`absolute transition-all duration-300 ${
                  theme === "light"
                    ? "rotate-0 scale-100 text-amber-500"
                    : "rotate-90 scale-0 text-amber-500"
                }`}
              />
              <Moon
                size={18}
                className={`absolute transition-all duration-300 ${
                  theme === "dark"
                    ? "rotate-0 scale-100 text-blue-400"
                    : "-rotate-90 scale-0 text-blue-400"
                }`}
              />
            </button>

            <div className="flex items-center gap-2 text-sm theme-text-secondary">
              <User size={16} />
              <span className="hidden md:inline">{user.name}</span>
            </div>
            <button onClick={handleLogout} className="btn-ghost p-2 theme-text-muted hover:text-red-500" title="Logout">
              <LogOut size={16} />
            </button>
          </div>
        </div>
      </div>
    </nav>
  );
}
