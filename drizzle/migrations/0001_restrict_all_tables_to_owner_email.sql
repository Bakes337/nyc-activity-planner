DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['activities','activity_ratings','followed_organizers','monitor_suggestions','monitored_urls','organizer_suggestions','scrape_cache','spotify_connection','spotify_playlist'] LOOP
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', t || '_authenticated_all', t);
    EXECUTE format($p$CREATE POLICY %I ON public.%I FOR ALL TO authenticated
      USING (lower((select auth.jwt()) ->> 'email') = 'alexandra.baker337@gmail.com')
      WITH CHECK (lower((select auth.jwt()) ->> 'email') = 'alexandra.baker337@gmail.com')$p$, t || '_owner_all', t);
  END LOOP;
END $$;