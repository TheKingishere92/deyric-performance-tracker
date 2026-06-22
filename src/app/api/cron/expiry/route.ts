import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Lead expiry sweep.
// - Mark Lead.status='no_show' if booked_at + 60min passed and not worked.
// - Mark Lead.status='unqualified' if unqualified_deadline passed.
// - Mark Prospect.pool_status='exhausted' if total_attempts >= max_attempts.
// - Emit performance_events.lead_expired + notifications.lead_expiring.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: run expiry queries.
  return NextResponse.json({ ok: true, job: "expiry" });
}

export const GET = POST;
