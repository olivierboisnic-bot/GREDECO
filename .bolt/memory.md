# Project memory

## Product intent & audience

- French-language quoting/estimation software ("logiciel de devis") for studies/essais.
- Target users manage a price/service list and generate quotes (devis) for clients.
- Core features: prestation catalog with prices and TVA, quote creation, quote history, Excel price-list import.
- Quotes include "objectifs" (study objectives) with associated measurement/observation times (T0, T1, T28…) that propagate onto quote lines.
- Negative pre-study times use the **T-x prefix** (T-3, T-7, T-20…), not D-x.
- "T Immediat" (also "T imm") is a distinct time value.

## Brand personality & voice

- UI and assistant responses in French; tone clear, direct, safety-conscious around data.

## Visual design & UX direction

- Vite + React, JSX, Tailwind CSS, Lucide React icons. Follow `.bolt/prompt` for global UI constraints.
- Time entry per objective: preset quick buttons plus a free-form field for custom values (e.g. T-20).
- Preset negative-time buttons labeled like « T-3 (3 jours avant) », « T-7 (1 semaine avant) ».

## Decisions, constraints & rationale

- **Single shared time-sorting function** used everywhere; any new time display must reuse it. Current canonical order (user-revised): negative times (T-7, T-3…) → **T0** → **T Immediat / T imm** → other times (T15min, T2H, T7, T28…). Applies to buttons, objectives, quote lines, reload, preview, PDF, Excel export. Earlier rule (T Immediat before T0) was reversed per user request; PDF/preview and quote-generation screen have their own copies of the sort — all aligned.
- Study-duration calculation excludes negative times since they precede launch.
- Quote lines snapshot their own name, price, and TVA rather than linking live to the catalog, so catalog edits never alter historical quotes.
- Excel import is non-destructive: updates existing prestations, adds new ones; quote history preserved.
- Mandatory services ("rapport intermédiaire", "rapport final") duplicated in a quote each carry a unique internal reference — independent edits/deletes; values persist across reloads.
- Previously saved D-x values in existing quotes are displayed as-is, not auto-migrated.
- Note: existing quotes must be re-opened and re-saved to store the new sort order in their data; new quotes get it automatically.
- Proposed safe pattern: "Archiver" action to hide a prestation from new quotes while retaining it in history.

## Open questions & assumptions

- Assumption: archiving should keep old quote lines intact even if the catalog entry is inactive.
- Unresolved: exact import matching key for existing prestations (by name or id).
- Unresolved: whether archived prestations appear in an archive view or are fully hidden.
- Unresolved: whether individual prestation deletion should become archiving or keep cascade with stronger confirmation.
- Unresolved: whether old D-x entries need migration UI or leave as-is.
- Pending manual verification: (1) end-to-end quote test with both mandatory reports (create, save, reopen); (2) T-x negative time on an objective — display, sorting, save; (3) T0 vs T Immediat together on an objective/quote line — confirm T0 appears first everywhere, including preview/PDF copies.