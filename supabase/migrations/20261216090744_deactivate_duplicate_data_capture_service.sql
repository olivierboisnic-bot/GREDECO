/*
# Deactivate duplicate "Gestion des données (Data capture)" service

1. Context
  - Two mandatory clinical services exist in the catalog for data management:
    "Gestion des données (Data capture)" at 955 € (the erroneous duplicate)
    and "Gestion des donnees Data capt" at 900 € (the correct one).
  - Both are type `mandatory_clinical`, so both were auto-added to every
    clinical quotation, producing two data-management lines.
  - The duplicate appears in 3 historical quotation items (3 quotations).
    To preserve quote history, the service is DEACTIVATED (is_active = false),
    not deleted: historical lines keep their data, new quotations no longer
    include it, and the catalog screen no longer shows it.
  - This is an UPDATE of one row, not a destructive operation. Idempotent.

2. Modified Tables
  - `services`: set `is_active = false` for the duplicate row only.

3. Security
  - No change to RLS, policies, or grants.
*/

UPDATE services
SET is_active = false
WHERE id = 'c6d93eff-dfc6-4a2e-86bd-de94cb5bf364'
  AND name = 'Gestion des données (Data capture)';
