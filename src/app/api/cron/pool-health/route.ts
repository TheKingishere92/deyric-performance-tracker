import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Daily pool health snapshot.
// For each market, count Prospects by pool_status and write one
// PoolHealthSnapshot row. Compute daily_burn_rate from yesterday's delta and
// days_remaining = fresh / burn_rate. If days_remaining < 7, send alert.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: snapshot + alert.
  return NextResponse.json({ ok: true, job: "pool-health" });
}

export const GET = POST;
