-- 015_create_rls_policies.sql
-- Row-Level Security across all tables.
-- - Setters: see own data (assignments, daily_stats, leads where setter_id = self).
-- - Closers: see own leads + own stats.
-- - Admins:  see everything.
-- - Leaderboard fields on users (full_name, role, performance_score, tier, ranks)
--   are readable by all authenticated users via a public view.

-- ----- is_admin helper ------------------------------------------------------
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

-- ----- users ----------------------------------------------------------------
DROP POLICY IF EXISTS users_self_read     ON public.users;
DROP POLICY IF EXISTS users_admin_all     ON public.users;
DROP POLICY IF EXISTS users_leaderboard   ON public.users;

CREATE POLICY users_self_read     ON public.users FOR SELECT USING (id = auth.uid());
CREATE POLICY users_leaderboard   ON public.users FOR SELECT USING (auth.uid() IS NOT NULL);
CREATE POLICY users_admin_all     ON public.users FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- shifts ---------------------------------------------------------------
DROP POLICY IF EXISTS shifts_read       ON public.shifts;
DROP POLICY IF EXISTS shifts_admin_all  ON public.shifts;

CREATE POLICY shifts_read      ON public.shifts FOR SELECT USING (auth.uid() IS NOT NULL);
CREATE POLICY shifts_admin_all ON public.shifts FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- performance_events ---------------------------------------------------
DROP POLICY IF EXISTS pe_self_read      ON public.performance_events;
DROP POLICY IF EXISTS pe_admin_all      ON public.performance_events;

CREATE POLICY pe_self_read ON public.performance_events
  FOR SELECT USING (setter_id = auth.uid() OR closer_id = auth.uid());
CREATE POLICY pe_admin_all ON public.performance_events
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- prospects ------------------------------------------------------------
DROP POLICY IF EXISTS prospects_assigned_read ON public.prospects;
DROP POLICY IF EXISTS prospects_admin_all     ON public.prospects;

CREATE POLICY prospects_assigned_read ON public.prospects
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.prospect_assignments pa
      WHERE pa.prospect_id = prospects.id
        AND pa.setter_id   = auth.uid()
    )
  );
CREATE POLICY prospects_admin_all ON public.prospects
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- prospect_assignments -------------------------------------------------
DROP POLICY IF EXISTS pa_self        ON public.prospect_assignments;
DROP POLICY IF EXISTS pa_admin_all   ON public.prospect_assignments;

CREATE POLICY pa_self      ON public.prospect_assignments FOR SELECT USING (setter_id = auth.uid());
CREATE POLICY pa_self_upd  ON public.prospect_assignments FOR UPDATE USING (setter_id = auth.uid());
CREATE POLICY pa_admin_all ON public.prospect_assignments FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- daily_stats ----------------------------------------------------------
DROP POLICY IF EXISTS ds_self        ON public.daily_stats;
DROP POLICY IF EXISTS ds_admin_all   ON public.daily_stats;

CREATE POLICY ds_self      ON public.daily_stats FOR SELECT USING (user_id = auth.uid());
CREATE POLICY ds_admin_all ON public.daily_stats FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- leads ----------------------------------------------------------------
DROP POLICY IF EXISTS leads_setter_read  ON public.leads;
DROP POLICY IF EXISTS leads_closer_read  ON public.leads;
DROP POLICY IF EXISTS leads_closer_upd   ON public.leads;
DROP POLICY IF EXISTS leads_admin_all    ON public.leads;

CREATE POLICY leads_setter_read ON public.leads FOR SELECT USING (setter_id = auth.uid());
CREATE POLICY leads_closer_read ON public.leads FOR SELECT USING (closer_id = auth.uid());
CREATE POLICY leads_closer_upd  ON public.leads FOR UPDATE USING (closer_id = auth.uid());
CREATE POLICY leads_admin_all   ON public.leads FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- payouts --------------------------------------------------------------
DROP POLICY IF EXISTS payouts_self        ON public.payouts;
DROP POLICY IF EXISTS payouts_admin_all   ON public.payouts;

CREATE POLICY payouts_self      ON public.payouts FOR SELECT USING (user_id = auth.uid());
CREATE POLICY payouts_admin_all ON public.payouts FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- strikes --------------------------------------------------------------
DROP POLICY IF EXISTS strikes_self        ON public.strikes;
DROP POLICY IF EXISTS strikes_admin_all   ON public.strikes;

CREATE POLICY strikes_self      ON public.strikes FOR SELECT USING (user_id = auth.uid());
CREATE POLICY strikes_admin_all ON public.strikes FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- qa_reviews -----------------------------------------------------------
DROP POLICY IF EXISTS qa_self        ON public.qa_reviews;
DROP POLICY IF EXISTS qa_admin_all   ON public.qa_reviews;

CREATE POLICY qa_self      ON public.qa_reviews FOR SELECT USING (setter_id = auth.uid());
CREATE POLICY qa_admin_all ON public.qa_reviews FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- blacklist (admin only) -----------------------------------------------
DROP POLICY IF EXISTS blacklist_admin_all ON public.blacklist;
CREATE POLICY blacklist_admin_all ON public.blacklist FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- import_batches (admin only) ------------------------------------------
DROP POLICY IF EXISTS imports_admin_all ON public.import_batches;
CREATE POLICY imports_admin_all ON public.import_batches FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- notifications --------------------------------------------------------
DROP POLICY IF EXISTS notif_self        ON public.notifications;
DROP POLICY IF EXISTS notif_admin_all   ON public.notifications;

CREATE POLICY notif_self      ON public.notifications FOR SELECT USING (recipient_id = auth.uid());
CREATE POLICY notif_self_upd  ON public.notifications FOR UPDATE USING (recipient_id = auth.uid());
CREATE POLICY notif_admin_all ON public.notifications FOR ALL    USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ----- pool_health_snapshots (admin read, system write) ---------------------
DROP POLICY IF EXISTS phs_admin_all ON public.pool_health_snapshots;
CREATE POLICY phs_admin_all ON public.pool_health_snapshots FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
