/*
# Recreate study_objectives table

1. Context
  - The `study_objectives` table (one row per study objective, storing its
    measurement timepoints and linked services) is missing from the live
    database, although the application code writes to it when saving a
    quotation. Saving a quotation fails with "Could not find the table
    'public.study_objectives' in the schema cache" (HTTP 404, PGRST205).
  - This migration recreates the table. It is idempotent and safe to re-run.
  - No historical data is lost: the table is empty or absent, and quotation
    data also lives in the `objectives_data` JSON column of `quotations`.

2. New Tables
  - `study_objectives`
    - `id` (uuid, primary key, default gen_random_uuid())
    - `quotation_id` (uuid, NOT NULL, foreign key to quotations, cascade delete)
    - `name` (text, NOT NULL) — objective name
    - `timepoints` (text[]) — measurement timepoints, e.g. {T0,T28}
    - `service_ids` (uuid[]) — linked service ids
    - `created_at` (timestamptz, default now())

3. Security
  - RLS enabled. The app requires sign-in; policies are scoped to
    `authenticated` and allow members to manage objectives for quotations.
  - Grants: SELECT/INSERT/UPDATE/DELETE on the table for `authenticated`
    (the frontend reads back objectives after save) and `service_role`.

4. Notes
  - Index on `quotation_id` for the per-quotation reads and deletes the app does.
*/

CREATE TABLE IF NOT EXISTS study_objectives (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  quotation_id uuid REFERENCES quotations(id) ON DELETE CASCADE NOT NULL,
  name text NOT NULL,
  timepoints text[] DEFAULT ARRAY['T0', 'T28'],
  service_ids uuid[] DEFAULT ARRAY[]::uuid[],
  created_at timestamptz DEFAULT now()
);

ALTER TABLE study_objectives ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON study_objectives TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON study_objectives TO service_role;

DROP POLICY IF EXISTS "Authenticated users can view study objectives" ON study_objectives;
CREATE POLICY "Authenticated users can view study objectives"
ON study_objectives FOR SELECT
TO authenticated
USING (true);

DROP POLICY IF EXISTS "Authenticated users can insert study objectives" ON study_objectives;
CREATE POLICY "Authenticated users can insert study objectives"
ON study_objectives FOR INSERT
TO authenticated
WITH CHECK (true);

DROP POLICY IF EXISTS "Authenticated users can update study objectives" ON study_objectives;
CREATE POLICY "Authenticated users can update study objectives"
ON study_objectives FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

DROP POLICY IF EXISTS "Authenticated users can delete study objectives" ON study_objectives;
CREATE POLICY "Authenticated users can delete study objectives"
ON study_objectives FOR DELETE
TO authenticated
USING (true);

CREATE INDEX IF NOT EXISTS idx_study_objectives_quotation_id ON study_objectives(quotation_id);
