import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// End-of-period payout generator.
// For each user in the closing period:
//   1. Sum daily_stats.earnings_cents → base.
//   2. Add bonus_earned events → bonus_amount_cents (incl. first-10 bonus).
//   3. Add closer commission from payment_collected events.
//   4. Subtract strikes.deduction_cents.
//   5. Insert Payout row with status='pending_approval', send notification.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: implement payout generation.
  return NextResponse.json({ ok: true, job: "payouts" });
}

export const GET = POST;
