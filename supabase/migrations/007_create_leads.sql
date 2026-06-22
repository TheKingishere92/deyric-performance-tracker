-- 007_create_leads.sql
-- Booked appointments — handed from setter to closer.

CREATE TABLE IF NOT EXISTS public.leads (
  id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  prospect_id           UUID REFERENCES public.prospects(id) ON DELETE SET NULL,
  prospect_name         TEXT NOT NULL,
  prospect_company      TEXT,
  prospect_phone        TEXT,
  prospect_email        TEXT,
  market                TEXT NOT NULL CHECK (market IN ('us','uk')),
  setter_id             UUID NOT NULL REFERENCES public.users(id) ON DELETE RESTRICT,
  closer_id             UUID REFERENCES public.users(id) ON DELETE SET NULL,
  cal_com_booking_uid   TEXT,
  status                TEXT NOT NULL DEFAULT 'new'
    CHECK (status IN ('new','in_progress','closed_won','closed_lost','no_show','unqualified')),
  qualified             BOOLEAN,
  qualification_notes   TEXT,
  closer_notes          TEXT,
  deal_value_cents      BIGINT,
  booked_at             TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  received_at           TIMESTAMPTZ,
  worked_at             TIMESTAMPTZ,
  dispositioned_at      TIMESTAMPTZ,
  qualified_at          TIMESTAMPTZ,
  unqualified_deadline  TIMESTAMPTZ,
  expires_at            TIMESTAMPTZ,
  created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at            TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_leads_setter      ON public.leads(setter_id);
CREATE INDEX IF NOT EXISTS idx_leads_closer      ON public.leads(closer_id);
CREATE INDEX IF NOT EXISTS idx_leads_status      ON public.leads(status);
CREATE INDEX IF NOT EXISTS idx_leads_market      ON public.leads(market);
CREATE INDEX IF NOT EXISTS idx_leads_booked_at   ON public.leads(booked_at DESC);
CREATE INDEX IF NOT EXISTS idx_leads_cal_uid     ON public.leads(cal_com_booking_uid);

ALTER TABLE public.leads ENABLE ROW LEVEL SECURITY;
