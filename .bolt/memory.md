# Project memory

## Product intent & audience

- French-language quoting/estimation software ("logiciel de devis") for studies/essais.
- Target users manage a price/service list and generate quotes (devis) for clients.
- Core features: prestation catalog with prices and TVA, quote creation, quote history, Excel price-list import.
- Quotes include "objectifs" (study objectives) with associated measurement/observation times (T0, T1, T28…) that propagate onto quote lines.
- New capability: negative times (D-x, e.g. D-20, D-3) for actions to perform before the study starts.

## Brand personality & voice

- UI and assistant responses in French; tone clear, direct, safety-conscious around data.

## Visual design & UX direction

- Vite + React, JSX, Tailwind CSS, Lucide React icons. Follow `.bolt/prompt` for global UI constraints.
- Time entry per objective: preset quick buttons plus a free-form field for custom values (e.g. D-20).

## Decisions, constraints & rationale

- Quote lines snapshot their own name, price, and TVA rather than linking live to the catalog, so editing catalog prices never alters historical quotes.
- Excel import is non-destructive: updates existing prestations and adds new ones; quote history is preserved.
- Mandatory services ("rapport intermédiaire", "rapport final") duplicated in a quote each carry a unique internal reference — editing/deleting one line doesn't affect the other, and values persist across reloads.
- Negative times (D-x) added: preset buttons D-3 and D-7, plus free-form entry for any D-x; validation and chronological sorting implemented (D-x times appear before T0, then positive T-times). Study-duration calculation excludes negative times since they precede launch.
- Proposed safe pattern: "Archiver" action to hide a prestation from new quotes while retaining it in history.

## Open questions & assumptions

- Assumption: archiving should keep old quote lines intact even if the catalog entry is inactive.
- Unresolved: exact import matching key for existing prestations (by name or id) during non-destructive update.
- Unresolved: whether archived prestations appear in an archive view or are fully hidden.
- Unresolved: whether individual prestation deletion should become archiving or keep cascade with stronger confirmation.
- Manual verification still pending: (1) end-to-end quote test with both mandatory reports (create, save, reopen); (2) adding a D-3 on an objective to confirm display and save; compilation confirmed passing.