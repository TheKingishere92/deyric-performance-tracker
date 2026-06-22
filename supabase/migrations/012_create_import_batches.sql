-- 012_create_import_batches.sql

CREATE TABLE IF NOT EXISTS public.import_batches (
  id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  filename             TEXT NOT NULL,
  market               TEXT NOT NULL CHECK (market IN ('us','uk')),
  total_rows           INTEGER NOT NULL DEFAULT 0,
  imported             INTEGER NOT NULL DEFAULT 0,
  duplicates_skipped   INTEGER NOT NULL DEFAULT 0,
  blacklisted_skipped  INTEGER NOT NULL DEFAULT 0,
  invalid_skipped      INTEGER NOT NULL DEFAULT 0,
  imported_by          UUID NOT NULL REFERENCES public.users(id) ON DELETE RESTRICT,
  created_at           TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_imports_created ON public.import_batches(created_at DESC);

ALTER TABLE public.import_batches ENABLE ROW LEVEL SECURITY;
