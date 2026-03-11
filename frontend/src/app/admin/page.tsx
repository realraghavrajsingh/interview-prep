"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { useAuth } from "@/lib/auth-context";
import { api } from "@/lib/api";
import type { SubscriptionInfo, OrgInfo } from "@/lib/types";
import Navbar from "@/components/Navbar";
import LoadingSpinner from "@/components/LoadingSpinner";
import {
  Building2, Users, Plus, Trash2, CreditCard, BarChart3,
  Shield, Settings, Crown, UserPlus,
} from "lucide-react";

export default function AdminPage() {
  const { user, loading: authLoading } = useAuth();
  const router = useRouter();
  const [subscription, setSubscription] = useState<SubscriptionInfo | null>(null);
  const [orgs, setOrgs] = useState<OrgInfo[]>([]);
  const [selectedOrgId, setSelectedOrgId] = useState<number | null>(null);
  const [members, setMembers] = useState<{ userId: number; userName: string; userEmail: string; role: string; joinedAt: string }[]>([]);
  const [loading, setLoading] = useState(true);
  const [showCreateOrg, setShowCreateOrg] = useState(false);
  const [showAddMember, setShowAddMember] = useState(false);
  const [orgName, setOrgName] = useState("");
  const [orgSlug, setOrgSlug] = useState("");
  const [memberEmail, setMemberEmail] = useState("");

  useEffect(() => {
    if (!authLoading && !user) { router.push("/auth"); return; }
    if (!user) return;

    const load = async () => {
      try {
        const [sub, myOrgs] = await Promise.all([
          api.subscriptions.current(),
          api.organizations.my(),
        ]);
        setSubscription(sub);
        setOrgs(myOrgs);
        if (myOrgs.length > 0) {
          setSelectedOrgId(myOrgs[0].orgId);
          const m = await api.organizations.members(myOrgs[0].orgId);
          setMembers(m);
        }
      } catch (e) { console.error(e); }
      finally { setLoading(false); }
    };
    load();
  }, [user, authLoading, router]);

  const handleCreateOrg = async () => {
    if (!orgName.trim() || !orgSlug.trim()) return;
    try {
      await api.organizations.create(orgName, orgSlug);
      const myOrgs = await api.organizations.my();
      setOrgs(myOrgs);
      setShowCreateOrg(false);
      setOrgName(""); setOrgSlug("");
    } catch (e: unknown) {
      alert(e instanceof Error ? e.message : "Failed to create organization");
    }
  };

  const handleAddMember = async () => {
    if (!memberEmail.trim() || !selectedOrgId) return;
    try {
      await api.organizations.addMember(selectedOrgId, memberEmail);
      const m = await api.organizations.members(selectedOrgId);
      setMembers(m);
      setShowAddMember(false);
      setMemberEmail("");
    } catch (e: unknown) {
      alert(e instanceof Error ? e.message : "Failed to add member");
    }
  };

  const handleRemoveMember = async (userId: number) => {
    if (!selectedOrgId || !confirm("Remove this member?")) return;
    try {
      await api.organizations.removeMember(selectedOrgId, userId);
      const m = await api.organizations.members(selectedOrgId);
      setMembers(m);
    } catch (e: unknown) {
      alert(e instanceof Error ? e.message : "Failed to remove member");
    }
  };

  const handleOrgSelect = async (orgId: number) => {
    setSelectedOrgId(orgId);
    try {
      const m = await api.organizations.members(orgId);
      setMembers(m);
    } catch (e) { console.error(e); }
  };

  if (authLoading || loading) return <><Navbar /><LoadingSpinner className="mt-32" /></>;
  if (!user) return null;

  return (
    <>
      <Navbar />
      <main className="mx-auto max-w-6xl px-4 py-8 sm:px-6 lg:px-8">
        <h1 className="text-3xl font-bold theme-text mb-8">Admin Dashboard</h1>

        <div className="grid gap-6 lg:grid-cols-3 mb-8">
          {/* Subscription Card */}
          <div className="card lg:col-span-2">
            <div className="flex items-center gap-3 mb-4">
              <CreditCard size={20} className="text-brand-400" />
              <h2 className="text-lg font-semibold theme-text">Subscription</h2>
            </div>
            {subscription && (
              <div className="grid gap-4 sm:grid-cols-2">
                <div>
                  <div className="text-sm theme-text-muted">Current Plan</div>
                  <div className="text-xl font-bold theme-text flex items-center gap-2">
                    {subscription.plan.displayName}
                    {subscription.plan.name !== "free" && <Crown size={16} className="text-amber-400" />}
                  </div>
                </div>
                <div>
                  <div className="text-sm theme-text-muted">Status</div>
                  <div className="text-xl font-bold text-emerald-400">{subscription.subscription.status}</div>
                </div>
                <div>
                  <div className="text-sm theme-text-muted">AI Chats Today</div>
                  <div className="text-xl font-bold theme-text">
                    {subscription.usage.aiChatsUsedToday} / {subscription.usage.aiChatsLimit === -1 ? "∞" : subscription.usage.aiChatsLimit}
                  </div>
                  <div className="mt-1 h-2 rounded-full bg-gray-200 dark:bg-gray-800 overflow-hidden">
                    <div
                      className="h-full bg-brand-500 rounded-full"
                      style={{
                        width: subscription.usage.aiChatsLimit === -1 ? "5%"
                          : `${Math.min(100, (subscription.usage.aiChatsUsedToday / subscription.usage.aiChatsLimit) * 100)}%`
                      }}
                    />
                  </div>
                </div>
                <div>
                  <div className="text-sm theme-text-muted">Questions This Month</div>
                  <div className="text-xl font-bold theme-text">
                    {subscription.usage.questionsViewedThisMonth}
                  </div>
                </div>
              </div>
            )}
            <button onClick={() => router.push("/pricing")} className="btn-secondary mt-4 text-sm gap-1">
              <Settings size={14} /> Manage Subscription
            </button>
          </div>

          {/* Quick Stats */}
          <div className="card">
            <div className="flex items-center gap-3 mb-4">
              <BarChart3 size={20} className="text-purple-400" />
              <h2 className="text-lg font-semibold theme-text">Quick Stats</h2>
            </div>
            <div className="space-y-4">
              <div className="flex justify-between">
                <span className="text-sm theme-text-secondary">Organizations</span>
                <span className="font-bold theme-text">{orgs.length}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-sm theme-text-secondary">Team Members</span>
                <span className="font-bold theme-text">{members.length}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-sm theme-text-secondary">Role</span>
                <span className="font-bold text-brand-400">{user.role}</span>
              </div>
            </div>
          </div>
        </div>

        {/* Organization Management */}
        <div className="card">
          <div className="flex items-center justify-between mb-6">
            <div className="flex items-center gap-3">
              <Building2 size={20} className="text-brand-400" />
              <h2 className="text-lg font-semibold theme-text">Organizations</h2>
            </div>
            <button onClick={() => setShowCreateOrg(true)} className="btn-primary text-sm gap-1">
              <Plus size={14} /> Create Organization
            </button>
          </div>

          {showCreateOrg && (
            <div className="mb-6 rounded-lg border theme-border bg-gray-100 dark:bg-gray-800/30 p-4">
              <h3 className="text-sm font-semibold theme-text mb-3">New Organization</h3>
              <div className="grid gap-3 sm:grid-cols-2">
                <input className="input" placeholder="Organization name" value={orgName}
                  onChange={(e) => { setOrgName(e.target.value); setOrgSlug(e.target.value.toLowerCase().replace(/[^a-z0-9]/g, "-")); }} />
                <input className="input" placeholder="slug (URL-friendly)" value={orgSlug}
                  onChange={(e) => setOrgSlug(e.target.value)} />
              </div>
              <div className="flex gap-2 mt-3">
                <button onClick={handleCreateOrg} className="btn-primary text-sm">Create</button>
                <button onClick={() => setShowCreateOrg(false)} className="btn-ghost text-sm">Cancel</button>
              </div>
            </div>
          )}

          {orgs.length === 0 ? (
            <p className="text-sm theme-text-muted">No organizations yet. Create one to invite your team.</p>
          ) : (
            <>
              <div className="flex gap-2 mb-4">
                {orgs.map((org) => (
                  <button
                    key={org.orgId}
                    onClick={() => handleOrgSelect(org.orgId)}
                    className={`badge px-3 py-1.5 cursor-pointer transition-all ${
                      selectedOrgId === org.orgId
                        ? "bg-brand-500/20 text-brand-400 ring-1 ring-brand-500/30"
                        : "bg-gray-200 dark:bg-gray-800 theme-text-secondary hover:theme-text"
                    }`}
                  >
                    {org.orgName}
                  </button>
                ))}
              </div>

              {/* Members Table */}
              <div className="flex items-center justify-between mb-3">
                <h3 className="text-sm font-semibold theme-text-secondary flex items-center gap-2">
                  <Users size={14} /> Team Members
                </h3>
                <button onClick={() => setShowAddMember(true)} className="btn-secondary text-xs gap-1">
                  <UserPlus size={12} /> Add Member
                </button>
              </div>

              {showAddMember && (
                <div className="mb-4 flex gap-2">
                  <input className="input flex-1" placeholder="Email address" value={memberEmail}
                    onChange={(e) => setMemberEmail(e.target.value)} />
                  <button onClick={handleAddMember} className="btn-primary text-sm">Invite</button>
                  <button onClick={() => setShowAddMember(false)} className="btn-ghost text-sm">Cancel</button>
                </div>
              )}

              <div className="rounded-lg border theme-border overflow-hidden">
                <table className="w-full text-sm">
                  <thead>
                    <tr className="bg-gray-100 dark:bg-gray-800/50 theme-text-secondary">
                      <th className="text-left px-4 py-2 font-medium">Name</th>
                      <th className="text-left px-4 py-2 font-medium">Email</th>
                      <th className="text-left px-4 py-2 font-medium">Role</th>
                      <th className="text-left px-4 py-2 font-medium">Joined</th>
                      <th className="px-4 py-2"></th>
                    </tr>
                  </thead>
                  <tbody>
                    {members.map((m) => (
                      <tr key={m.userId} className="border-t theme-border">
                        <td className="px-4 py-3 theme-text">{m.userName}</td>
                        <td className="px-4 py-3 theme-text-secondary">{m.userEmail}</td>
                        <td className="px-4 py-3">
                          <span className={`badge ${m.role === "OWNER" ? "bg-amber-500/10 text-amber-400" : "bg-gray-200 dark:bg-gray-800 theme-text-secondary"}`}>
                            {m.role === "OWNER" && <Shield size={10} className="mr-1" />}
                            {m.role}
                          </span>
                        </td>
                        <td className="px-4 py-3 theme-text-muted">{new Date(m.joinedAt).toLocaleDateString()}</td>
                        <td className="px-4 py-3 text-right">
                          {m.role !== "OWNER" && (
                            <button onClick={() => handleRemoveMember(m.userId)} className="btn-ghost p-1 theme-text-muted hover:text-red-400">
                              <Trash2 size={14} />
                            </button>
                          )}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </>
          )}
        </div>
      </main>
    </>
  );
}
