-- 003_create_performance_events.sql
-- The append-only event ledger. Every behavior/outcome becomes a row here.

CREATE TABLE IF NOT EXISTS public.performance_events (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type   TEXT NOT NULL CHECK (event_type IN (
    'appointment_booked','appointment_attended','appointment_unqualified',
    'appointment_no_show','appointment_rescheduled','appointment_cancelled',
    'close_signed','payment_collected','refund_processed',
    'strike_issued','bonus_earned',
    'prospect_dialed','prospect_no_answer','prospect_voicemail','prospect_callback',
    'prospect_not_interested','prospect_wrong_number','prospect_dnc',
    'lead_booked','lead_expired',
    'clock_in','clock_out','heartbeat','status_change'
  )),
  setter_id    UUID REFERENCES public.users(id) ON DELETE SET NULL,
  closer_id    UUID REFERENCES public.users(id) ON DELETE SET NULL,
  service_id   UUID,
  booking_id   UUID,
  prospect_id  UUID,
  lead_id      UUID,
  amount_cents BIGINT,
  meta         JSONB NOT NULL DEFAULT '{}'::JSONB,
  occurred_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_pe_event_type   ON public.performance_events(event_type);
CREATE INDEX IF NOT EXISTS idx_pe_setter_id    ON public.performance_events(setter_id);
CREATE INDEX IF NOT EXISTS idx_pe_closer_id    ON public.performance_events(closer_id);
CREATE INDEX IF NOT EXISTS idx_pe_lead_id      ON public.performance_events(lead_id);
CREATE INDEX IF NOT EXISTS idx_pe_prospect_id  ON public.performance_events(prospect_id);
CREATE INDEX IF NOT EXISTS idx_pe_occurred_at  ON public.performance_events(occurred_at DESC);
CREATE INDEX IF NOT EXISTS idx_pe_setter_date  ON public.performance_events(setter_id, occurred_at);
CREATE INDEX IF NOT EXISTS idx_pe_closer_date  ON public.performance_events(closer_id, occurred_at);

ALTER TABLE public.performance_events ENABLE ROW LEVEL SECURITY;
