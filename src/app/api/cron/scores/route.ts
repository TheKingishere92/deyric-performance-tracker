import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Recompute users.performance_score + performance_tier + ranks (setter_rank,
// closer_rank). Score formula lives in a SQL function; this job calls it and
// then DENSE_RANK()s within each role.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: invoke SQL function recompute_scores().
  return NextResponse.json({ ok: true, job: "scores" });
}

export const GET = POST;
