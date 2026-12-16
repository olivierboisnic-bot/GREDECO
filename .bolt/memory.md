# Project memory

## Product intent & audience

- French-language quoting/estimation software ("logiciel de devis") for studies/essais, now extended to bilingual FR/EN quotes.
- Target users manage a price/service list and generate quotes (devis) for clients.
- Core features: prestation catalog with prices and TVA, quote creation, quote history, Excel price-list import.
- Quotes include "objectifs" (study objectives) with associated measurement/observation times (T0, T1, T28…) that propagate onto quote lines.
- Negative pre-study times use the **T-x prefix** (T-3, T-7, T-20…), not D-x. "T Immediat" (also "T imm") is a distinct time value.
- Quote language is selectable and stored with the quote (e.g. "en" persisted in DB); UI and PDF follow it.

## Brand personality & voice

- UI and assistant responses in French; tone clear, direct, safety-conscious around data.
- Quotes themselves must be fully in the quote's language — no hard-coded French labels.

## Visual design & UX direction

- Vite + React, JSX, Tailwind CSS, Lucide React icons. Follow `.bolt/prompt` for global UI constraints.
- Time entry per objective: preset quick buttons plus a free-form field for custom values (e.g. T-20).
- Preset negative-time buttons labeled like « T-3 (3 jours avant) », « T-7 (1 semaine avant) ».
- Quote preview (`QuotationPreview`) is the single rendered surface for screen and PDF; all labels (date, quote number, client, study, design, table columns, totals, terms & conditions, signatures, bank info) must come from the translation layer keyed on quote language; date format localizes per language.

## Decisions, constraints & rationale

- **Single shared time-sorting function** used everywhere. Canonical order: negative times (T-7, T-3…) → **T0** → **T Immediat / T imm** → other times (T15min, T2H, T7, T28…). Applies to buttons, objectives, quote lines, reload, preview, PDF, Excel export. PDF/preview and quote-generation screen have aligned copies.
- Study-duration calculation excludes negative times since they precede launch.
- Quote lines snapshot their own name, price, and TVA rather than linking live to the catalog, so catalog edits never alter historical quotes.
- Excel import is non-destructive: updates existing prestations, adds new ones; quote history preserved.
- **Mandatory services are language-specific**: catalog has FR and EN versions (rapport final, bibliographie, gestion des données, recrutement des panélistes, achat de tissus) with identical prices. Adding mandatory services auto-filters by quote language; language change is a recalculation trigger so obligatoires update on language switch. Section labels (« SERVICES OBLIGATOIRES », « OBJECTIF », « Temps de mesure/Durée ») follow quote language.
- Previously saved D-x values in existing quotes are displayed as-is, not auto-migrated.
- Legacy quotes (incl. English quotes created before i18n) keep their frozen French mandatory lines; only new or re-saved quotes get language-correct lines.
- Proposed safe pattern: "Archiver" action to hide a prestation from new quotes while retaining it in history.

## Open questions & assumptions

- Assumption: archiving keeps old quote lines intact even if the catalog entry is inactive.
- Unresolved: exact import matching key for existing prestations (by name or id).
- Unresolved: whether archived prestations appear in an archive view or are fully hidden.
- Unresolved: whether prestation deletion should become archiving or keep cascade with stronger confirmation.
- Unresolved: whether old D-x entries need migration UI or leave as-is.
- Pending manual verification: (1) end-to-end quote test with both mandatory reports (create, save, reopen); (2) T-x negative time on an objective — display, sorting, save; (3) T0 vs T Immediat together — confirm T0 appears first everywhere; (4) new English quote shows English mandatory services and fully English PDF/preview (date format included); (5) language switch mid-quote updates mandatory lines correctly.