-- StatNurse pre-launch expressions of interest (early 2027 launch).
--
-- Migration 006 created nurse_signups with name/email/phone/source only, and
-- made phone NOT NULL. The pre-launch page asks nurses for more than that, and
-- adds a second audience (healthcare organisations) that had nowhere to go.
--
-- NOT YET APPLIED to the production project (ishxbkgouqmaollnbdul). The landing
-- page degrades gracefully until it is: if PostgREST rejects the new columns it
-- retries with the 006 columns and packs the extra answers into `source`, so no
-- registration is lost. Apply this, then that fallback simply stops firing.

-- ---------------------------------------------------------------- nurses ----

-- Mobile is optional on the new form, so the 006 NOT NULL has to go.
ALTER TABLE public.nurse_signups ALTER COLUMN phone DROP NOT NULL;

ALTER TABLE public.nurse_signups ADD COLUMN IF NOT EXISTS state            TEXT;
ALTER TABLE public.nurse_signups ADD COLUMN IF NOT EXISTS role             TEXT;
ALTER TABLE public.nurse_signups ADD COLUMN IF NOT EXISTS care_setting     TEXT;
ALTER TABLE public.nurse_signups ADD COLUMN IF NOT EXISTS shifts_per_month TEXT;
ALTER TABLE public.nurse_signups ADD COLUMN IF NOT EXISTS consent          BOOLEAN NOT NULL DEFAULT false;

COMMENT ON COLUMN public.nurse_signups.consent IS
  'Ticked the consent box on the statnurse.app expression of interest form.';

-- ------------------------------------------------- healthcare organisations --

CREATE TABLE IF NOT EXISTS public.facility_signups (
  id                BIGSERIAL PRIMARY KEY,
  organisation      TEXT NOT NULL,
  name              TEXT NOT NULL,
  role              TEXT,
  email             TEXT NOT NULL,
  phone             TEXT,
  organisation_type TEXT,
  state             TEXT,
  pool_size         TEXT,
  consent           BOOLEAN NOT NULL DEFAULT false,
  source            TEXT,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Deliberately no UNIQUE on email: two people from the same organisation, or
-- one person enquiring about two sites, are both legitimate.
CREATE INDEX IF NOT EXISTS facility_signups_created_at_idx
  ON public.facility_signups (created_at DESC);
CREATE INDEX IF NOT EXISTS facility_signups_email_idx
  ON public.facility_signups (lower(email));

ALTER TABLE public.facility_signups ENABLE ROW LEVEL SECURITY;

-- Same posture as 006: anonymous visitors may insert their own row and nothing
-- else. They cannot read the table back, so one enquirer cannot see another.
DROP POLICY IF EXISTS "anon insert facility signups" ON public.facility_signups;
CREATE POLICY "anon insert facility signups"
  ON public.facility_signups
  FOR INSERT
  TO anon
  WITH CHECK (true);

DROP POLICY IF EXISTS "authenticated read facility signups" ON public.facility_signups;
CREATE POLICY "authenticated read facility signups"
  ON public.facility_signups
  FOR SELECT
  TO authenticated
  USING (true);
