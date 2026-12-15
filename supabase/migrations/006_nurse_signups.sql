-- StatNurse early-access signups
-- Stores nurse name/email/phone collected from the StatNurse landing page.
-- Public anon role can INSERT (so the static landing page can submit) but
-- cannot SELECT raw rows. A SECURITY DEFINER RPC exposes only the count.

CREATE TABLE IF NOT EXISTS public.nurse_signups (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone TEXT NOT NULL,
  source TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS nurse_signups_created_at_idx
  ON public.nurse_signups (created_at DESC);

ALTER TABLE public.nurse_signups ENABLE ROW LEVEL SECURITY;

-- Anonymous visitors can insert their own signup
DROP POLICY IF EXISTS "anon insert nurse signups" ON public.nurse_signups;
CREATE POLICY "anon insert nurse signups"
  ON public.nurse_signups
  FOR INSERT
  TO anon
  WITH CHECK (true);

-- Authenticated users (admin app) can read everything
DROP POLICY IF EXISTS "authenticated read nurse signups" ON public.nurse_signups;
CREATE POLICY "authenticated read nurse signups"
  ON public.nurse_signups
  FOR SELECT
  TO authenticated
  USING (true);

-- Public count RPC: returns only the row count, no PII
CREATE OR REPLACE FUNCTION public.get_nurse_signup_count()
RETURNS INTEGER
LANGUAGE sql
SECURITY DEFINER
STABLE
SET search_path = public
AS $$
  SELECT COUNT(*)::INTEGER FROM public.nurse_signups;
$$;

GRANT EXECUTE ON FUNCTION public.get_nurse_signup_count() TO anon;
GRANT EXECUTE ON FUNCTION public.get_nurse_signup_count() TO authenticated;
