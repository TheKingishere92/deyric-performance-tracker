import { NextResponse } from "next/server";

// Cal.com booking webhook.
// Events to handle:
//   - BOOKING_CREATED      → insert Lead + performance_events.lead_booked
//   - BOOKING_RESCHEDULED  → performance_events.appointment_rescheduled
//   - BOOKING_CANCELLED    → performance_events.appointment_cancelled
//   - MEETING_ENDED        → performance_events.appointment_attended
// Verify HMAC with CAL_COM_WEBHOOK_SECRET before trusting the payload.

export async function POST(request: Request) {
  const payload = await request.json().catch(() => null);
  if (!payload) {
    return NextResponse.json({ error: "invalid_payload" }, { status: 400 });
  }
  // TODO: verify signature, branch on triggerEvent, persist via service client.
  return NextResponse.json({ ok: true });
}

export async function GET() {
  return NextResponse.json({ ok: true, route: "cal-com" });
}
