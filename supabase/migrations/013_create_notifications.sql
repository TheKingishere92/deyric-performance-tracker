-- 013_create_notifications.sql

CREATE TABLE IF NOT EXISTS public.notifications (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  recipient_id  UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  type          TEXT NOT NULL CHECK (type IN (
    'lead_booked','lead_closed_won','lead_closed_lost','lead_no_show','lead_unqualified',
    'lead_expiring','lead_escalated','shift_reminder','performance_update','new_daily_list',
    'callback_due','payout_ready','payout_approved','payout_paid','strike_warning',
    'strike_issued','status_terminated','bonus_earned','first_10_progress','qa_flagged'
  )),
  title         TEXT NOT NULL,
  body          TEXT,
  lead_id       UUID REFERENCES public.leads(id) ON DELETE SET NULL,
  read          BOOLEAN NOT NULL DEFAULT FALSE,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_notif_recipient ON public.notifications(recipient_id, read, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_notif_created   ON public.notifications(created_at DESC);

ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;
