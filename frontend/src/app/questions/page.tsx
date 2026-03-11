"use client";

import { useEffect, useState, useCallback, Suspense } from "react";
import { useSearchParams, useRouter } from "next/navigation";
import { api } from "@/lib/api";
import type { Question, Category, Difficulty, TargetRole } from "@/lib/types";
import Navbar from "@/components/Navbar";
import DifficultyBadge from "@/components/DifficultyBadge";
import LoadingSpinner from "@/components/LoadingSpinner";
import Link from "next/link";
import { Search, Filter, ChevronLeft, ChevronRight, Tag } from "lucide-react";

function QuestionsContent() {
  const searchParams = useSearchParams();
  const router = useRouter();

  const [questions, setQuestions] = useState<Question[]>([]);
  const [categories, setCategories] = useState<Category[]>([]);
  const [totalPages, setTotalPages] = useState(0);
  const [loading, setLoading] = useState(true);

  const [search, setSearch] = useState(searchParams.get("search") || "");
  const [categoryId, setCategoryId] = useState<number | undefined>(
    searchParams.get("categoryId") ? Number(searchParams.get("categoryId")) : undefined
  );
  const [difficulty, setDifficulty] = useState<Difficulty | undefined>(
    (searchParams.get("difficulty") as Difficulty) || undefined
  );
  const [targetRole, setTargetRole] = useState<TargetRole | undefined>(
    (searchParams.get("targetRole") as TargetRole) || undefined
  );
  const [page, setPage] = useState(0);

  useEffect(() => {
    api.categories.list().then(setCategories).catch(console.error);
  }, []);

  const fetchQuestions = useCallback(async () => {
    setLoading(true);
    try {
      const res = await api.questions.list({ categoryId, difficulty, targetRole, search, page, size: 12 });
      setQuestions(res.content);
      setTotalPages(res.totalPages);
    } catch (err) {
      console.error(err);
    } finally {
      setLoading(false);
    }
  }, [categoryId, difficulty, targetRole, search, page]);

  useEffect(() => {
    fetchQuestions();
  }, [fetchQuestions]);

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    setPage(0);
    fetchQuestions();
  };

  const clearFilters = () => {
    setSearch("");
    setCategoryId(undefined);
    setDifficulty(undefined);
    setTargetRole(undefined);
    setPage(0);
  };

  return (
    <main className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
      <div className="mb-8">
        <h1 className="text-3xl font-bold theme-text">Question Bank</h1>
        <p className="mt-1 theme-text-secondary">
          Browse and search interview questions across all domains
        </p>
      </div>

      {/* Search & Filters */}
      <div className="mb-6 card">
        <form onSubmit={handleSearch} className="flex gap-3">
          <div className="relative flex-1">
            <Search size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-gray-500" />
            <input
              type="text"
              className="input pl-10"
              placeholder="Search questions..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
            />
          </div>
          <button type="submit" className="btn-primary">Search</button>
        </form>

        <div className="mt-4 flex flex-wrap gap-3">
          <div className="flex items-center gap-2">
            <Filter size={14} className="text-gray-500" />
            <span className="text-sm text-gray-500">Filters:</span>
          </div>

          <select
            className="input w-auto text-sm py-1.5"
            value={categoryId ?? ""}
            onChange={(e) => { setCategoryId(e.target.value ? Number(e.target.value) : undefined); setPage(0); }}
          >
            <option value="">All Categories</option>
            {categories.map((c) => (
              <option key={c.id} value={c.id}>{c.name}</option>
            ))}
          </select>

          <select
            className="input w-auto text-sm py-1.5"
            value={difficulty ?? ""}
            onChange={(e) => { setDifficulty((e.target.value || undefined) as Difficulty | undefined); setPage(0); }}
          >
            <option value="">All Difficulties</option>
            <option value="EASY">Easy</option>
            <option value="MEDIUM">Medium</option>
            <option value="HARD">Hard</option>
            <option value="EXPERT">Expert</option>
          </select>

          <select
            className="input w-auto text-sm py-1.5"
            value={targetRole ?? ""}
            onChange={(e) => { setTargetRole((e.target.value || undefined) as TargetRole | undefined); setPage(0); }}
          >
            <option value="">All Roles</option>
            <option value="SENIOR">Senior</option>
            <option value="STAFF">Staff</option>
            <option value="QA">QA</option>
            <option value="DEVOPS">DevOps</option>
            <option value="ARCHITECT">Architect</option>
            <option value="BOTH">Common (All)</option>
          </select>

          {(categoryId || difficulty || targetRole || search) && (
            <button onClick={clearFilters} className="text-sm text-brand-400 hover:text-brand-300">
              Clear all
            </button>
          )}
        </div>
      </div>

      {/* Questions Grid */}
      {loading ? (
        <LoadingSpinner className="mt-16" />
      ) : questions.length === 0 ? (
        <div className="mt-16 text-center">
          <div className="theme-text-muted text-lg">No questions found</div>
          <p className="mt-2 text-sm theme-text-muted">Try adjusting your filters or search terms</p>
        </div>
      ) : (
        <>
          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {questions.map((q) => (
              <Link
                key={q.id}
                href={`/questions/${q.id}`}
                className="card group hover:border-brand-500/30 transition-all cursor-pointer"
              >
                <div className="flex items-start justify-between gap-2">
                  <DifficultyBadge difficulty={q.difficulty} />
                  <span className="badge bg-gray-100 dark:bg-gray-800 theme-text-secondary ring-1 ring-gray-300 dark:ring-gray-700">
                    {q.targetRole === "BOTH" ? "All Levels" : q.targetRole}
                  </span>
                </div>
                <h3 className="mt-3 font-semibold theme-text group-hover:text-brand-500 dark:group-hover:text-brand-400 transition-colors line-clamp-2">
                  {q.title}
                </h3>
                <p className="mt-2 text-sm theme-text-muted line-clamp-2">{q.content}</p>
                <div className="mt-4 flex items-center justify-between">
                  <span className="text-xs theme-text-muted">{q.categoryName}</span>
                  {q.tags && q.tags.length > 0 && (
                    <div className="flex items-center gap-1">
                      <Tag size={10} className="text-gray-600" />
                      <span className="text-xs text-gray-600">{q.tags.length} tags</span>
                    </div>
                  )}
                </div>
              </Link>
            ))}
          </div>

          {/* Pagination */}
          {totalPages > 1 && (
            <div className="mt-8 flex items-center justify-center gap-2">
              <button
                onClick={() => setPage(Math.max(0, page - 1))}
                disabled={page === 0}
                className="btn-ghost p-2 disabled:opacity-30"
              >
                <ChevronLeft size={16} />
              </button>
              <span className="text-sm theme-text-secondary">
                Page {page + 1} of {totalPages}
              </span>
              <button
                onClick={() => setPage(Math.min(totalPages - 1, page + 1))}
                disabled={page >= totalPages - 1}
                className="btn-ghost p-2 disabled:opacity-30"
              >
                <ChevronRight size={16} />
              </button>
            </div>
          )}
        </>
      )}
    </main>
  );
}

export default function QuestionsPage() {
  return (
    <>
      <Navbar />
      <Suspense fallback={<LoadingSpinner className="mt-32" />}>
        <QuestionsContent />
      </Suspense>
    </>
  );
}
