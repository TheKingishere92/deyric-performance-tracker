import Link from "next/link";
import {
  LayoutDashboard,
  Users,
  PhoneCall,
  Handshake,
  Clock,
  Building2,
  Upload,
  Inbox,
  Trophy,
  Activity,
  Wallet,
  ClipboardCheck,
  AlertTriangle,
  Bell,
  Ban,
} from "lucide-react";

const NAV: { href: string; label: string; icon: React.ComponentType<{ className?: string }> }[] = [
  { href: "/admin", label: "Command Center", icon: LayoutDashboard },
  { href: "/admin/team", label: "Team", icon: Users },
  { href: "/admin/setters", label: "Setters", icon: PhoneCall },
  { href: "/admin/closers", label: "Closers", icon: Handshake },
  { href: "/admin/shifts", label: "Shifts", icon: Clock },
  { href: "/admin/prospects", label: "Prospects", icon: Building2 },
  { href: "/admin/import", label: "Import", icon: Upload },
  { href: "/admin/leads", label: "Leads", icon: Inbox },
  { href: "/admin/leaderboard", label: "Leaderboard", icon: Trophy },
  { href: "/admin/pool-health", label: "Pool Health", icon: Activity },
  { href: "/admin/payouts", label: "Payouts", icon: Wallet },
  { href: "/admin/qa", label: "QA", icon: ClipboardCheck },
  { href: "/admin/strikes", label: "Strikes", icon: AlertTriangle },
  { href: "/admin/alerts", label: "Alerts", icon: Bell },
  { href: "/admin/blacklist", label: "Blacklist", icon: Ban },
];

export default function AdminLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <div className="flex min-h-screen">
      <aside className="hidden w-60 shrink-0 border-r border-[rgba(255,255,255,0.06)] bg-[#0A0A0D] md:flex md:flex-col">
        <div className="border-b border-[rgba(255,255,255,0.06)] px-5 py-4">
          <p className="text-xs uppercase tracking-widest text-[#6B7280]">
            Deyric
          </p>
          <p className="text-sm font-semibold text-[#D4A020]">Admin</p>
        </div>
        <nav className="flex-1 overflow-y-auto px-2 py-3">
          <ul className="space-y-0.5">
            {NAV.map(({ href, label, icon: Icon }) => (
              <li key={href}>
                <Link
                  href={href}
                  className="flex items-center gap-2 rounded-md px-3 py-2 text-sm text-[#E8E8EC] transition-colors hover:bg-white/5"
                >
                  <Icon className="h-4 w-4 text-[#6B7280]" />
                  {label}
                </Link>
              </li>
            ))}
          </ul>
        </nav>
        <div className="border-t border-[rgba(255,255,255,0.06)] px-5 py-3 text-xs text-[#6B7280]">
          v0.1.0
        </div>
      </aside>

      <main className="flex-1 overflow-y-auto p-6">{children}</main>
    </div>
  );
}
