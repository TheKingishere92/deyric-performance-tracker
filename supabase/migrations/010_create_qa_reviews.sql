-- 010_create_qa_reviews.sql

CREATE TABLE IF NOT EXISTS public.qa_reviews (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id          UUID,
  lead_id             UUID REFERENCES public.leads(id) ON DELETE SET NULL,
  setter_id           UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  reviewer_id         UUID REFERENCES public.users(id) ON DELETE SET NULL,
  status              TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN ('pending','approved','flagged_fraud','flagged_low_quality')),
  notes               TEXT,
  call_recording_url  TEXT,
  created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  reviewed_at         TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_qa_setter ON public.qa_reviews(setter_id);
CREATE INDEX IF NOT EXISTS idx_qa_status ON public.qa_reviews(status);

ALTER TABLE public.qa_reviews ENABLE ROW LEVEL SECURITY;
