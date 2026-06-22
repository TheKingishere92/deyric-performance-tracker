-- 008_create_payouts.sql
-- One row per user per pay period.

CREATE TABLE IF NOT EXISTS public.payouts (
  id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id                 UUID NOT NULL REFERENCES public.users(id) ON DELETE RESTRICT,
  period_start            DATE NOT NULL,
  period_end              DATE NOT NULL,
  base_amount_cents       BIGINT NOT NULL DEFAULT 0,
  bonus_amount_cents      BIGINT NOT NULL DEFAULT 0,
  commission_amount_cents BIGINT NOT NULL DEFAULT 0,
  deductions_cents        BIGINT NOT NULL DEFAULT 0,
  total_cents             BIGINT NOT NULL DEFAULT 0,
  status                  TEXT NOT NULL DEFAULT 'pending_approval'
    CHECK (status IN ('pending_approval','approved','paid','disputed','cancelled')),
  payment_method          TEXT,
  payment_reference       TEXT,
  approved_by             UUID REFERENCES public.users(id) ON DELETE SET NULL,
  approved_at             TIMESTAMPTZ,
  paid_at                 TIMESTAMPTZ,
  breakdown               JSONB,
  created_at              TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_payouts_user_period ON public.payouts(user_id, period_start DESC);
CREATE INDEX IF NOT EXISTS idx_payouts_status      ON public.payouts(status);

ALTER TABLE public.payouts ENABLE ROW LEVEL SECURITY;
