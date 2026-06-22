-- 002_alter_users.sql
-- Extend the existing public.users table with Deyric-specific fields.
-- Assumes a `public.users` table already exists with at minimum (id UUID PK, email TEXT).

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS hire_date              DATE,
  ADD COLUMN IF NOT EXISTS payment_method         TEXT,
  ADD COLUMN IF NOT EXISTS payment_account        TEXT,
  ADD COLUMN IF NOT EXISTS first_10_bonus_paid    BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS first_10_deadline      DATE,
  ADD COLUMN IF NOT EXISTS country                TEXT,
  ADD COLUMN IF NOT EXISTS timezone               TEXT,
  ADD COLUMN IF NOT EXISTS phone                  TEXT,
  ADD COLUMN IF NOT EXISTS user_status            TEXT,
  ADD COLUMN IF NOT EXISTS role                   TEXT NOT NULL DEFAULT 'setter'
    CHECK (role IN ('admin','setter','closer')),
  ADD COLUMN IF NOT EXISTS closer_id              UUID REFERENCES public.users(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS shift_id               UUID REFERENCES public.shifts(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS last_heartbeat         TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS last_active            TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS clock_in_at            TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS status                 TEXT NOT NULL DEFAULT 'offline'
    CHECK (status IN ('active','idle','break','offline')),
  ADD COLUMN IF NOT EXISTS performance_score      NUMERIC NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS performance_tier       TEXT NOT NULL DEFAULT 'unranked'
    CHECK (performance_tier IN ('elite','solid','underperforming','on_notice','unranked')),
  ADD COLUMN IF NOT EXISTS setter_rank            INTEGER,
  ADD COLUMN IF NOT EXISTS closer_rank            INTEGER,
  ADD COLUMN IF NOT EXISTS daily_lead_quota       INTEGER NOT NULL DEFAULT 30,
  ADD COLUMN IF NOT EXISTS cal_com_event_url      TEXT,
  ADD COLUMN IF NOT EXISTS created_at             TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  ADD COLUMN IF NOT EXISTS updated_at             TIMESTAMPTZ NOT NULL DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_role           ON public.users(role);
CREATE INDEX IF NOT EXISTS idx_users_shift_id       ON public.users(shift_id);
CREATE INDEX IF NOT EXISTS idx_users_closer_id      ON public.users(closer_id);
CREATE INDEX IF NOT EXISTS idx_users_status         ON public.users(status);
CREATE INDEX IF NOT EXISTS idx_users_perf_score     ON public.users(performance_score DESC);
