import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Daily housekeeping.
// - Purge heartbeat events older than 7 days.
// - Archive completed ProspectAssignments older than 90 days.
// - Mark idle users as 'offline' if last_heartbeat > 15 min and clock_in_at set.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: run cleanup queries.
  return NextResponse.json({ ok: true, job: "cleanup" });
}

export const GET = POST;
