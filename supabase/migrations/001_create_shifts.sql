-- 001_create_shifts.sql
-- Shifts define market, timezone, hours, active days, and lead allocation.

CREATE TABLE IF NOT EXISTS public.shifts (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name            TEXT NOT NULL,
  target_market   TEXT NOT NULL CHECK (target_market IN ('us_east','us_central','us_west','uk')),
  market_timezone TEXT NOT NULL,
  start_time      TIME NOT NULL,
  end_time        TIME NOT NULL,
  active_days     INTEGER[] NOT NULL DEFAULT ARRAY[1,2,3,4,5],
  leads_per_setter INTEGER NOT NULL DEFAULT 30,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_shifts_target_market ON public.shifts(target_market);

ALTER TABLE public.shifts ENABLE ROW LEVEL SECURITY;
