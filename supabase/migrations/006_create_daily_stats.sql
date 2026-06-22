-- 006_create_daily_stats.sql
-- One row per user per day — populated by the hourly aggregate cron.

CREATE TABLE IF NOT EXISTS public.daily_stats (
  id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id               UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  date                  DATE NOT NULL,
  leads_assigned        INTEGER NOT NULL DEFAULT 0,
  leads_dialed          INTEGER NOT NULL DEFAULT 0,
  leads_untouched       INTEGER NOT NULL DEFAULT 0,
  calls_made            INTEGER NOT NULL DEFAULT 0,
  no_answers            INTEGER NOT NULL DEFAULT 0,
  voicemails            INTEGER NOT NULL DEFAULT 0,
  wrong_numbers         INTEGER NOT NULL DEFAULT 0,
  callbacks_set         INTEGER NOT NULL DEFAULT 0,
  leads_booked          INTEGER NOT NULL DEFAULT 0,
  qualified_shows       INTEGER NOT NULL DEFAULT 0,
  leads_received        INTEGER NOT NULL DEFAULT 0,
  leads_closed          INTEGER NOT NULL DEFAULT 0,
  leads_lost            INTEGER NOT NULL DEFAULT 0,
  leads_no_show         INTEGER NOT NULL DEFAULT 0,
  leads_unqualified     INTEGER NOT NULL DEFAULT 0,
  clock_in_at           TIMESTAMPTZ,
  clock_out_at          TIMESTAMPTZ,
  total_active_minutes  INTEGER NOT NULL DEFAULT 0,
  scheduled_minutes     INTEGER NOT NULL DEFAULT 0,
  late_minutes          INTEGER NOT NULL DEFAULT 0,
  calls_per_hour        NUMERIC NOT NULL DEFAULT 0,
  booking_rate          NUMERIC NOT NULL DEFAULT 0,
  close_rate            NUMERIC NOT NULL DEFAULT 0,
  dial_through_rate     NUMERIC NOT NULL DEFAULT 0,
  lead_quality_rate     NUMERIC NOT NULL DEFAULT 0,
  attendance_pct        NUMERIC NOT NULL DEFAULT 0,
  earnings_cents        BIGINT NOT NULL DEFAULT 0,
  created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (user_id, date)
);

CREATE INDEX IF NOT EXISTS idx_ds_user_date   ON public.daily_stats(user_id, date DESC);
CREATE INDEX IF NOT EXISTS idx_ds_date        ON public.daily_stats(date DESC);

ALTER TABLE public.daily_stats ENABLE ROW LEVEL SECURITY;
