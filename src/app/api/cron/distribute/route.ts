import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Morning lead distribution.
// For each active setter on shift today:
//   1. Pull users.daily_lead_quota (or shift.leads_per_setter) prospects from
//      the FRESH pool for their market (skip blacklisted).
//   2. Insert ProspectAssignment rows (assigned_date=today, disposition=pending).
//   3. Flip Prospect.pool_status='assigned'.
//   4. Send notification: 'new_daily_list'.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: implement distribution algorithm.
  return NextResponse.json({ ok: true, job: "distribute" });
}

export const GET = POST;
