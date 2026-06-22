-- 004_create_prospects.sql
-- The dialable universe — one row per unique phone number per market.

CREATE TABLE IF NOT EXISTS public.prospects (
  id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  business_name        TEXT NOT NULL,
  phone                TEXT NOT NULL,
  email                TEXT,
  address              TEXT,
  city                 TEXT,
  state                TEXT,
  country              TEXT,
  category             TEXT,
  website              TEXT,
  rating               NUMERIC,
  reviews_count        INTEGER,
  market               TEXT NOT NULL CHECK (market IN ('us','uk')),
  pool_status          TEXT NOT NULL DEFAULT 'fresh'
    CHECK (pool_status IN ('fresh','assigned','dialed','callback','booked','exhausted','dead','dnc')),
  total_attempts       INTEGER NOT NULL DEFAULT 0,
  max_attempts         INTEGER NOT NULL DEFAULT 6,
  last_dialed_at       TIMESTAMPTZ,
  last_dialed_by       UUID REFERENCES public.users(id) ON DELETE SET NULL,
  callback_date        TIMESTAMPTZ,
  callback_setter_id   UUID REFERENCES public.users(id) ON DELETE SET NULL,
  qualifying_answers   JSONB,
  import_batch_id      UUID,
  imported_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_at           TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at           TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX IF NOT EXISTS uniq_prospects_phone     ON public.prospects(phone);
CREATE INDEX IF NOT EXISTS idx_prospects_pool_status       ON public.prospects(pool_status);
CREATE INDEX IF NOT EXISTS idx_prospects_market            ON public.prospects(market);
CREATE INDEX IF NOT EXISTS idx_prospects_callback_date     ON public.prospects(callback_date);
CREATE INDEX IF NOT EXISTS idx_prospects_market_status     ON public.prospects(market, pool_status);

ALTER TABLE public.prospects ENABLE ROW LEVEL SECURITY;
