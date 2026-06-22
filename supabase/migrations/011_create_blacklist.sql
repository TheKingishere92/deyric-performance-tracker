-- 011_create_blacklist.sql

CREATE TABLE IF NOT EXISTS public.blacklist (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  phone         TEXT NOT NULL UNIQUE,
  reason        TEXT NOT NULL CHECK (reason IN ('dnc_request','wrong_number','legal','manual')),
  reported_by   UUID REFERENCES public.users(id) ON DELETE SET NULL,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_blacklist_phone ON public.blacklist(phone);

ALTER TABLE public.blacklist ENABLE ROW LEVEL SECURITY;
