import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// First-10 bonus + milestone bonuses.
// - For each setter with first_10_bonus_paid=false: count qualified shows since
//   hire_date. If >=10 AND inside first_10_deadline, emit bonus_earned event
//   and set first_10_bonus_paid=true.
// - Other milestone bonuses (monthly top, streak, etc.) live here too.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: bonus computation.
  return NextResponse.json({ ok: true, job: "bonuses" });
}

export const GET = POST;
