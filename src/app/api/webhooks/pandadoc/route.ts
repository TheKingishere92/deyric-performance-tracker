import { NextResponse } from "next/server";

// PandaDoc webhook.
// Events to handle:
//   - document.state_changed (completed) → performance_events.close_signed,
//     update Lead.status=closed_won, deal_value_cents from document total.
// Verify signature with PANDADOC_WEBHOOK_SECRET.

export async function POST(request: Request) {
  const payload = await request.json().catch(() => null);
  if (!payload) {
    return NextResponse.json({ error: "invalid_payload" }, { status: 400 });
  }
  // TODO: verify signature, branch on event_type, persist.
  return NextResponse.json({ ok: true });
}

export async function GET() {
  return NextResponse.json({ ok: true, route: "pandadoc" });
}
