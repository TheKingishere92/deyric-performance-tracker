-- 005_create_prospect_assignments.sql
-- One row per setter × prospect × day. Tracks disposition.

CREATE TABLE IF NOT EXISTS public.prospect_assignments (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  prospect_id     UUID NOT NULL REFERENCES public.prospects(id) ON DELETE CASCADE,
  setter_id       UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  assigned_date   DATE NOT NULL DEFAULT CURRENT_DATE,
  disposition     TEXT NOT NULL DEFAULT 'pending'
    CHECK (disposition IN ('pending','no_answer','voicemail','callback','not_interested','wrong_number','dnc','booked')),
  dialed_at       TIMESTAMPTZ,
  notes           TEXT,
  callback_date   TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (prospect_id, setter_id, assigned_date)
);

CREATE INDEX IF NOT EXISTS idx_pa_setter_date   ON public.prospect_assignments(setter_id, assigned_date);
CREATE INDEX IF NOT EXISTS idx_pa_prospect      ON public.prospect_assignments(prospect_id);
CREATE INDEX IF NOT EXISTS idx_pa_disposition   ON public.prospect_assignments(disposition);

ALTER TABLE public.prospect_assignments ENABLE ROW LEVEL SECURITY;
