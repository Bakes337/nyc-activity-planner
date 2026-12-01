DROP POLICY IF EXISTS user_profile_authenticated_all ON public.user_profile;
CREATE POLICY user_profile_owner_all ON public.user_profile
FOR ALL TO authenticated
USING (lower((select auth.jwt()) ->> 'email') = 'alexandra.baker337@gmail.com')
WITH CHECK (lower((select auth.jwt()) ->> 'email') = 'alexandra.baker337@gmail.com');