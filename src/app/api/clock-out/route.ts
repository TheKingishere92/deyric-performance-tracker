import { NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";

// Setter or closer clocks out. Writes:
//   - users.status='offline', users.clock_in_at=null
//   - performance_events.clock_out
//   - daily_stats.clock_out_at, total_active_minutes (computed)
export async function POST() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    return NextResponse.json({ error: "unauthorized" }, { status: 401 });
  }

  // TODO: write clock_out event + finalize daily_stats for today.
  return NextResponse.json({ ok: true, userId: user.id });
}
