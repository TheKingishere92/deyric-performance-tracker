import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Random QA sampling.
// Pick N% of yesterday's bookings (weighted toward setters with low
// performance_tier) and insert QAReview rows with status='pending'.
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: sample bookings.
  return NextResponse.json({ ok: true, job: "qa-sample" });
}

export const GET = POST;
