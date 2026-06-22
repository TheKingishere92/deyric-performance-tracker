import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Hourly aggregation: roll up performance_events into daily_stats for each
// user (UPSERT on user_id + date). Recompute derived metrics:
//   booking_rate, close_rate, dial_through_rate, lead_quality_rate,
//   attendance_pct, calls_per_hour, earnings_cents.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: implement aggregation.
  return NextResponse.json({ ok: true, job: "aggregate" });
}

export const GET = POST;
