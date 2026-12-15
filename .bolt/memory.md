# Project memory

## Product intent & audience

- French-language quoting/estimation software ("logiciel de devis") for studies/essais.
- Target users manage a price/service list and generate quotes (devis) for clients.
- Core features: prestation catalog with prices and TVA, quote creation, quote history, Excel price-list import.
- Quotes include "objectifs" (study objectives) with associated measurement/observation times (T0, T1, T28…) that propagate onto quote lines.
- Negative pre-study times use the **T-x prefix** (T-3, T-7, T-20…), not D-x — explicit user request for consistency with T-format.
- "T Immediat" (also written "T imm") is a distinct time value that must always sort **before T0** everywhere (objectives, quote lines, preview, PDF, Excel export).

## Brand personality & voice

- UI and assistant responses in French; tone clear, direct, safety-conscious around data.

## Visual design & UX direction

- Vite + React, JSX, Tailwind CSS, Lucide React icons. Follow `.bolt/prompt` for global UI constraints.
- Time entry per objective: preset quick buttons plus a free-form field for custom values (e.g. T-20).
- Preset negative-time buttons labeled like « T-3 (3 jours avant) », « T-7 (1 semaine avant) ».

## Decisions, constraints & rationale

- **Single shared time-sorting function** now used everywhere; prior ad-hoc numeric sorts mishandled "T Immediat" (placed it after T0). Fixed in: quote-line time add/remove, mandatory-services list, and the quote-generation screen. Any future time display must reuse this function.
- Negative times use T-x prefix, sorted chronologically before T0; study-duration calculation excludes them since they precede launch.
- Quote lines snapshot their own name, price, and TVA rather than linking live to the catalog, so editing catalog prices never alters historical quotes.
- Excel import is non-destructive: updates existing prestations and adds new ones; quote history is preserved.
- Mandatory services ("rapport intermédiaire", "rapport final") duplicated in a quote each carry a unique internal reference — editing/deleting one line doesn't affect the other; values persist across reloads.
- Previously saved D-x values in existing quotes are displayed as-is, not auto-migrated.
- Proposed safe pattern: "Archiver" action to hide a prestation from new quotes while retaining it in history.

## Open questions & assumptions

- Assumption: archiving should keep old quote lines intact even if the catalog entry is inactive.
- Unresolved: exact import matching key for existing prestations (by name or id) during non-destructive update.
- Unresolved: whether archived prestations appear in an archive view or are fully hidden.
- Unresolved: whether individual prestation deletion should become archiving or keep cascade with stronger confirmation.
- Unresolved: whether old D-x entries need migration UI or leave as-is.
- Pending manual verification: (1) end-to-end quote test with both mandatory reports (create, save, reopen); (2) T-x negative time on an objective — display, sorting, save; (3) "T Immediat" + T0 checked together on an objective or quote line — confirm T Immediat appears first.