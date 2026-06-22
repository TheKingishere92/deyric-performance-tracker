import { NextResponse } from "next/server";

// Stripe webhook.
// Events to handle:
//   - payment_intent.succeeded → performance_events.payment_collected
//   - charge.refunded          → performance_events.refund_processed
// Verify with STRIPE_WEBHOOK_SECRET (constructEvent via stripe SDK or manual).

export async function POST(request: Request) {
  const payload = await request.text();
  if (!payload) {
    return NextResponse.json({ error: "invalid_payload" }, { status: 400 });
  }
  // TODO: verify signature, branch on event.type, persist.
  return NextResponse.json({ received: true });
}

export async function GET() {
  return NextResponse.json({ ok: true, route: "stripe" });
}
