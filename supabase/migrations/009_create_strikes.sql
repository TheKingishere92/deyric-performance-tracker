-- 009_create_strikes.sql
-- Strikes + auto-trigger on 3/5 thresholds.

CREATE TABLE IF NOT EXISTS public.strikes (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  reason          TEXT NOT NULL,
  booking_id      UUID,
  lead_id         UUID REFERENCES public.leads(id) ON DELETE SET NULL,
  issued_by       UUID NOT NULL REFERENCES public.users(id) ON DELETE RESTRICT,
  notes           TEXT,
  deduction_cents BIGINT NOT NULL DEFAULT 0,
  occurred_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_strikes_user_id ON public.strikes(user_id);
CREATE INDEX IF NOT EXISTS idx_strikes_date    ON public.strikes(occurred_at DESC);

ALTER TABLE public.strikes ENABLE ROW LEVEL SECURITY;

-- Trigger: after a strike is inserted, check rolling 30-day count.
-- 3 strikes  → user_status='on_notice', notification 'strike_warning'
-- 5 strikes  → user_status='terminated', users.status='offline', notification 'status_terminated'
CREATE OR REPLACE FUNCTION public.handle_strike_threshold()
RETURNS TRIGGER AS $$
DECLARE
  strike_count INTEGER;
BEGIN
  SELECT COUNT(*) INTO strike_count
  FROM public.strikes
  WHERE user_id = NEW.user_id
    AND occurred_at >= NOW() - INTERVAL '30 days';

  IF strike_count >= 5 THEN
    UPDATE public.users
       SET user_status = 'terminated',
           status      = 'offline',
           updated_at  = NOW()
     WHERE id = NEW.user_id;

    INSERT INTO public.notifications (recipient_id, type, title, body, created_at)
    VALUES (NEW.user_id, 'status_terminated',
            'Account terminated',
            'You have accrued 5 strikes in the last 30 days.', NOW());

  ELSIF strike_count >= 3 THEN
    UPDATE public.users
       SET user_status = 'on_notice',
           updated_at  = NOW()
     WHERE id = NEW.user_id;

    INSERT INTO public.notifications (recipient_id, type, title, body, created_at)
    VALUES (NEW.user_id, 'strike_warning',
            'Strike threshold reached',
            'You have ' || strike_count || ' strikes in the last 30 days. One more and termination is automatic.',
            NOW());
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS trg_strike_threshold ON public.strikes;
CREATE TRIGGER trg_strike_threshold
AFTER INSERT ON public.strikes
FOR EACH ROW EXECUTE FUNCTION public.handle_strike_threshold();
