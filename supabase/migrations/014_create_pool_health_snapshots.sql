-- 014_create_pool_health_snapshots.sql
-- One row per (date, market). Populated daily by the pool-health cron.

CREATE TABLE IF NOT EXISTS public.pool_health_snapshots (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  date              DATE NOT NULL,
  market            TEXT NOT NULL CHECK (market IN ('us','uk')),
  total_fresh       INTEGER NOT NULL DEFAULT 0,
  total_callback    INTEGER NOT NULL DEFAULT 0,
  total_assigned    INTEGER NOT NULL DEFAULT 0,
  total_exhausted   INTEGER NOT NULL DEFAULT 0,
  total_dead        INTEGER NOT NULL DEFAULT 0,
  total_dnc         INTEGER NOT NULL DEFAULT 0,
  total_booked      INTEGER NOT NULL DEFAULT 0,
  daily_burn_rate   NUMERIC NOT NULL DEFAULT 0,
  days_remaining    NUMERIC NOT NULL DEFAULT 0,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (date, market)
);

CREATE INDEX IF NOT EXISTS idx_phs_date_market ON public.pool_health_snapshots(date DESC, market);

ALTER TABLE public.pool_health_snapshots ENABLE ROW LEVEL SECURITY;
