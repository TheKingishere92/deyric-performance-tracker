-- 016_create_helper_functions.sql
-- RPC helpers used by app code.

-- ----- increment_stat -------------------------------------------------------
-- UPSERT one row in daily_stats and atomically bump a numeric column.
-- Usage from the app:
--   supabase.rpc('increment_stat', {
--     p_user_id: '...',
--     p_date:    '2026-05-19',
--     p_column:  'calls_made',
--     p_amount:  1
--   })
CREATE OR REPLACE FUNCTION public.increment_stat(
  p_user_id UUID,
  p_date    DATE,
  p_column  TEXT,
  p_amount  NUMERIC DEFAULT 1
) RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  allowed TEXT[] := ARRAY[
    'leads_assigned','leads_dialed','leads_untouched','calls_made','no_answers',
    'voicemails','wrong_numbers','callbacks_set','leads_booked','qualified_shows',
    'leads_received','leads_closed','leads_lost','leads_no_show','leads_unqualified',
    'total_active_minutes','scheduled_minutes','late_minutes','earnings_cents'
  ];
BEGIN
  IF NOT (p_column = ANY (allowed)) THEN
    RAISE EXCEPTION 'column % is not increment-safe', p_column;
  END IF;

  INSERT INTO public.daily_stats (user_id, date)
  VALUES (p_user_id, p_date)
  ON CONFLICT (user_id, date) DO NOTHING;

  EXECUTE format(
    'UPDATE public.daily_stats SET %I = COALESCE(%I, 0) + $1, updated_at = NOW() WHERE user_id = $2 AND date = $3',
    p_column, p_column
  ) USING p_amount, p_user_id, p_date;
END;
$$;

-- ----- is_shift_active ------------------------------------------------------
-- Returns TRUE if the given shift is currently inside its working window.
CREATE OR REPLACE FUNCTION public.is_shift_active(p_shift_id UUID)
RETURNS BOOLEAN
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
  s        public.shifts%ROWTYPE;
  local_ts TIMESTAMPTZ;
  dow      INTEGER;
  cur_time TIME;
BEGIN
  SELECT * INTO s FROM public.shifts WHERE id = p_shift_id;
  IF NOT FOUND THEN RETURN FALSE; END IF;

  local_ts := NOW() AT TIME ZONE s.market_timezone;
  dow      := EXTRACT(DOW FROM local_ts)::INT;
  cur_time := (local_ts)::TIME;

  RETURN (dow = ANY (s.active_days))
     AND cur_time BETWEEN s.start_time AND s.end_time;
END;
$$;

-- ----- is_admin (idempotent re-create — same as in 015) ---------------------
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN
LANGUAGE SQL
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.users
    WHERE id = auth.uid() AND role = 'admin'
  );
$$;

-- ----- updated_at touch trigger (shared) ------------------------------------
CREATE OR REPLACE FUNCTION public.touch_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at := NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DO $$
DECLARE
  t TEXT;
BEGIN
  FOREACH t IN ARRAY ARRAY[
    'shifts','users','prospects','prospect_assignments','daily_stats','leads'
  ]
  LOOP
    EXECUTE format(
      'DROP TRIGGER IF EXISTS trg_touch_%I ON public.%I;
       CREATE TRIGGER trg_touch_%I BEFORE UPDATE ON public.%I
       FOR EACH ROW EXECUTE FUNCTION public.touch_updated_at();',
      t, t, t, t
    );
  END LOOP;
END;
$$;
