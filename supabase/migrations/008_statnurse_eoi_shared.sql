-- StatNurse expressions of interest, on the SHARED project.
-- Combines 006 (nurse_signups) and 007 (extra columns + facility_signups),
-- which were written for the standalone StatNurse project. That project is
-- paused, so the EOI forms move here, where the website and CRM already live.
-- Additive only: creates two new tables, touches nothing existing.

CREATE TABLE IF NOT EXISTS public.nurse_signups (
  id               BIGSERIAL PRIMARY KEY,
  name             TEXT NOT NULL,
  email            TEXT NOT NULL UNIQUE,
  phone            TEXT,
  state            TEXT,
  role             TEXT,
  care_setting     TEXT,
  shifts_per_month TEXT,
  consent          BOOLEAN NOT NULL DEFAULT false,
  source           TEXT,
  created_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS nurse_signups_created_at_idx
  ON public.nurse_signups (created_at DESC);

ALTER TABLE public.nurse_signups ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "anon insert nurse signups" ON public.nurse_signups;
CREATE POLICY "anon insert nurse signups"
  ON public.nurse_signups FOR INSERT TO anon WITH CHECK (true);

DROP POLICY IF EXISTS "authenticated read nurse signups" ON public.nurse_signups;
CREATE POLICY "authenticated read nurse signups"
  ON public.nurse_signups FOR SELECT TO authenticated USING (true);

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

CREATE INDEX IF NOT EXISTS facility_signups_created_at_idx
  ON public.facility_signups (created_at DESC);
CREATE INDEX IF NOT EXISTS facility_signups_email_idx
  ON public.facility_signups (lower(email));

ALTER TABLE public.facility_signups ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "anon insert facility signups" ON public.facility_signups;
CREATE POLICY "anon insert facility signups"
  ON public.facility_signups FOR INSERT TO anon WITH CHECK (true);

DROP POLICY IF EXISTS "authenticated read facility signups" ON public.facility_signups;
CREATE POLICY "authenticated read facility signups"
  ON public.facility_signups FOR SELECT TO authenticated USING (true);
