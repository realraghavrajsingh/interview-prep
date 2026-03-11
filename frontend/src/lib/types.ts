export type Role = "SENIOR" | "STAFF" | "QA" | "DEVOPS" | "ARCHITECT" | "ADMIN";
export type Difficulty = "EASY" | "MEDIUM" | "HARD" | "EXPERT";
export type TargetRole = "SENIOR" | "STAFF" | "QA" | "DEVOPS" | "ARCHITECT" | "BOTH";
export type ProgressStatus = "NOT_STARTED" | "IN_PROGRESS" | "COMPLETED" | "NEEDS_REVIEW";
export type ChatMode = "EXPLAIN" | "INTERVIEW" | "REVIEW";

export interface User {
  userId: number;
  name: string;
  email: string;
  role: Role;
  token: string;
}

export interface Category {
  id: number;
  name: string;
  description: string;
  icon: string;
  sortOrder: number;
}

export interface Question {
  id: number;
  title: string;
  content: string;
  categoryId: number;
  categoryName: string;
  difficulty: Difficulty;
  targetRole: TargetRole;
  tags: string[];
}

export interface StructuredAnswer {
  explanation: string;
  codeExample: string;
  tradeoffs: string;
  pitfalls: string;
  seniorExpectation: string;
  staffExpectation: string;
  realWorldScenario: string;
}

export interface Answer {
  id: number;
  questionId: number;
  content: StructuredAnswer;
  authorType: "SYSTEM" | "USER";
}

export interface Progress {
  id: number;
  questionId: number;
  status: ProgressStatus;
  confidenceLevel: number;
  notes: string;
}

export interface Dashboard {
  totalQuestions: number;
  completedQuestions: number;
  inProgressQuestions: number;
  needsReviewQuestions: number;
  averageConfidence: number | null;
  categoryBreakdown: {
    categoryId: number;
    categoryName: string;
    totalQuestions: number;
    completedQuestions: number;
  }[];
}

export interface ChatMessage {
  role: string;
  content: string;
  timestamp: string;
}

export interface ChatResponse {
  sessionId: number;
  reply: string;
  history: ChatMessage[];
}

export interface PageResponse<T> {
  content: T[];
  totalPages: number;
  totalElements: number;
  number: number;
  size: number;
}

export interface SubscriptionPlan {
  id: number;
  name: string;
  displayName: string;
  priceMonthlyCents: number;
  priceYearlyCents: number;
  maxQuestions: number;
  maxAiChatsDaily: number;
  maxTeamMembers: number;
  features: string[];
  sortOrder: number;
}

export interface SubscriptionInfo {
  plan: {
    name: string;
    displayName: string;
    features: string[];
    priceMonthlyCents: number;
    priceYearlyCents: number;
  };
  subscription: {
    status: string;
    billingCycle?: string;
    currentPeriodEnd?: string;
  };
  usage: {
    aiChatsUsedToday: number;
    aiChatsLimit: number;
    questionsViewedThisMonth: number;
    questionsLimit: number;
    planName: string;
    planDisplayName: string;
  };
}

export interface PromptTemplate {
  id: number;
  slug: string;
  name: string;
  description: string;
  category: string;
  targetRole: string;
  mode: string;
  systemPrompt?: string;
  userPromptTemplate?: string;
  variables: string[];
  isPremium: boolean;
}

export interface OrgInfo {
  orgId: number;
  orgName: string;
  orgSlug: string;
  role: string;
  maxSeats: number;
}
