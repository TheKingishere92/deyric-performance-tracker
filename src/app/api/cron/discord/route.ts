import { NextResponse } from "next/server";
import { assertCronAuth } from "@/lib/cron-auth";

// Discord broadcasts.
//   Morning  : leaderboard top 3 + tier message
//   Hourly   : new bookings since last tick
//   EOD      : daily totals (bookings / qualified / closes / revenue)
//   Alerts   : pool depletion, missed shifts, fraud flags
export async function POST(request: Request) {
  const unauthorized = assertCronAuth(request);
  if (unauthorized) return unauthorized;
  // TODO: fire Discord webhook based on ?msg= param.
  return NextResponse.json({ ok: true, job: "discord" });
}

export const GET = POST;
