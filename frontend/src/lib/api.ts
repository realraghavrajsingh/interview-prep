import type {
  User, Category, Question, Answer, Progress, Dashboard,
  ChatResponse, ChatMode, PageResponse, Difficulty, TargetRole, ProgressStatus,
  SubscriptionPlan, SubscriptionInfo, PromptTemplate, OrgInfo,
} from "./types";

const API_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8080/api";

function getToken(): string | null {
  if (typeof window === "undefined") return null;
  const stored = localStorage.getItem("user");
  if (!stored) return null;
  return JSON.parse(stored).token;
}

async function request<T>(path: string, options: RequestInit = {}): Promise<T> {
  const token = getToken();
  const headers: Record<string, string> = {
    "Content-Type": "application/json",
    ...(options.headers as Record<string, string>),
  };
  if (token) headers["Authorization"] = `Bearer ${token}`;

  const res = await fetch(`${API_URL}${path}`, { ...options, headers });
  if (!res.ok) {
    const err = await res.json().catch(() => ({ error: res.statusText }));
    throw new Error(err.error || "Request failed");
  }
  return res.json();
}

export const api = {
  auth: {
    register: (data: { name: string; email: string; password: string; role: string }) =>
      request<User>("/auth/register", { method: "POST", body: JSON.stringify(data) }),

    login: (data: { email: string; password: string }) =>
      request<User>("/auth/login", { method: "POST", body: JSON.stringify(data) }),

    switchRole: (role: string) =>
      request<User>("/auth/role", { method: "PUT", body: JSON.stringify({ role }) }),
  },

  categories: {
    list: () => request<Category[]>("/categories"),
  },

  questions: {
    list: (params?: {
      categoryId?: number;
      difficulty?: Difficulty;
      targetRole?: TargetRole;
      search?: string;
      page?: number;
      size?: number;
    }) => {
      const sp = new URLSearchParams();
      if (params?.categoryId) sp.set("categoryId", String(params.categoryId));
      if (params?.difficulty) sp.set("difficulty", params.difficulty);
      if (params?.targetRole) sp.set("targetRole", params.targetRole);
      if (params?.search) sp.set("search", params.search);
      sp.set("page", String(params?.page ?? 0));
      sp.set("size", String(params?.size ?? 20));
      return request<PageResponse<Question>>(`/questions?${sp}`);
    },

    get: (id: number) => request<Question>(`/questions/${id}`),

    getAnswers: (id: number) => request<Answer[]>(`/questions/${id}/answers`),
  },

  progress: {
    list: () => request<Progress[]>("/progress"),

    update: (questionId: number, data: { status: ProgressStatus; confidenceLevel?: number; notes?: string }) =>
      request<Progress>(`/progress/questions/${questionId}`, {
        method: "PUT",
        body: JSON.stringify(data),
      }),

    dashboard: () => request<Dashboard>("/progress/dashboard"),
  },

  chat: {
    send: (data: { questionId: number; mode: ChatMode; message: string; sessionId?: number }) =>
      request<ChatResponse>("/chat", { method: "POST", body: JSON.stringify(data) }),
  },

  subscriptions: {
    plans: () => request<SubscriptionPlan[]>("/subscriptions/plans"),
    current: () => request<SubscriptionInfo>("/subscriptions/current"),
    subscribe: (planName: string, billingCycle: string) =>
      request<{ message: string; planName: string }>("/subscriptions/subscribe", {
        method: "POST", body: JSON.stringify({ planName, billingCycle }),
      }),
  },

  templates: {
    list: (params?: { category?: string; mode?: string }) => {
      const sp = new URLSearchParams();
      if (params?.category) sp.set("category", params.category);
      if (params?.mode) sp.set("mode", params.mode);
      return request<PromptTemplate[]>(`/templates?${sp}`);
    },
    get: (slug: string) => request<PromptTemplate>(`/templates/${slug}`),
    render: (slug: string, variables: Record<string, string>) =>
      request<{ systemPrompt: string; userPrompt: string }>(`/templates/${slug}/render`, {
        method: "POST", body: JSON.stringify({ variables }),
      }),
  },

  organizations: {
    my: () => request<OrgInfo[]>("/organizations/my"),
    create: (name: string, slug: string) =>
      request<{ id: number; name: string; slug: string }>("/organizations", {
        method: "POST", body: JSON.stringify({ name, slug }),
      }),
    members: (orgId: number) =>
      request<{ userId: number; userName: string; userEmail: string; role: string; joinedAt: string }[]>(
        `/organizations/${orgId}/members`
      ),
    addMember: (orgId: number, email: string) =>
      request<{ userId: number; role: string }>(`/organizations/${orgId}/members`, {
        method: "POST", body: JSON.stringify({ email }),
      }),
    removeMember: (orgId: number, userId: number) =>
      request<void>(`/organizations/${orgId}/members/${userId}`, { method: "DELETE" }),
  },
};
