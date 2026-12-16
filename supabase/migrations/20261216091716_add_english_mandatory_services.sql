/*
# Add English versions of mandatory services

1. New Rows (table: `services`)
  - Inserts English (langues = 'EN') counterparts for every active French
    mandatory service, with identical prices, VAT, type and multipliers:
    - "Rédaction de rapport final en français avec statistiques" (1590 €, mandatory_all)
      → "Final report writing with statistics"
    - "Bibliographie, réunions de préparation, synopsis" (740 €, mandatory_clinical)
      → "Bibliography, preparation meetings, synopsis"
    - "Gestion des donnees Data capt" (900 €, mandatory_clinical)
      → "Data capture management"
    - "Recrutement des panélistes niv 1" (62 €, mandatory_clinical)
      → "Panelist recruitment level 1"
    - "Achat de tissus / Matériel biologique" (82 €, mandatory_lab)
      → "Tissue purchase / Biological material"

2. Purpose
  - Quotations written in English must automatically include mandatory
    services in English (the generator now filters mandatory services by the
    quotation language, exactly like the objective service picker).

3. Idempotency & Safety
  - Pure INSERT, no UPDATE or DELETE: existing data untouched.
  - Re-running does nothing: the WHERE NOT EXISTS clause skips the insert if
    an active EN service of the same mandatory type already exists.
  - The deactivated duplicate "Gestion des données (Data capture)" (955 €,
    is_active = false) is ignored.
*/

INSERT INTO services (name, appareil, base_price, unit, category, is_active, tva_rate, type, multiplier_type, requires_conditions, langues)
SELECT
  CASE s.name
    WHEN 'Rédaction de rapport final en français avec statistiques' THEN 'Final report writing with statistics'
    WHEN 'Bibliographie, réunions de préparation, synopsis' THEN 'Bibliography, preparation meetings, synopsis'
    WHEN 'Gestion des donnees Data capt' THEN 'Data capture management'
    WHEN 'Recrutement des panélistes niv 1' THEN 'Panelist recruitment level 1'
    WHEN 'Achat de tissus / Matériel biologique' THEN 'Tissue purchase / Biological material'
  END AS name,
  s.appareil,
  s.base_price,
  s.unit,
  s.category,
  s.is_active,
  s.tva_rate,
  s.type,
  s.multiplier_type,
  s.requires_conditions,
  'EN' AS langues
FROM services s
WHERE s.langues = 'FR'
  AND s.is_active = true
  AND s.type IN ('mandatory_all', 'mandatory_clinical', 'mandatory_lab')
  AND s.name IN (
    'Rédaction de rapport final en français avec statistiques',
    'Bibliographie, réunions de préparation, synopsis',
    'Gestion des donnees Data capt',
    'Recrutement des panélistes niv 1',
    'Achat de tissus / Matériel biologique'
  )
  AND NOT EXISTS (
    SELECT 1 FROM services e
    WHERE e.langues = 'EN'
      AND e.is_active = true
      AND e.type = s.type
  );