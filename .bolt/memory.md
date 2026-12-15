# Project memory

## Product intent & audience

- French-language quoting/estimation software ("logiciel de devis").
- Target users manage a price/service list and generate quotes (devis) for clients.
- Core features: prestation catalog with prices and TVA, quote creation, quote history, Excel price-list import.

## Brand personality & voice

- UI and assistant responses in French; tone clear, direct, safety-conscious around data.

## Visual design & UX direction

- Vite + React, JSX, Tailwind CSS, Lucide React icons. Follow `.bolt/prompt` for global UI constraints.

## Decisions, constraints & rationale

- Quote lines snapshot their own name, price, and TVA rather than linking live to the catalog, so editing catalog prices never alters historical quotes.
- Excel import has been fixed to be non-destructive: updates existing prestations and adds new ones; quote history is preserved; old delete warning removed. The previously destructive import is gone.
- Mandatory services ("rapport intermédiaire", "rapport final") duplicated in a quote now each carry a unique internal reference — editing/deleting one line no longer affects the other, and values persist across reloads.
- Earlier destructive behavior of individual prestation deletion (cascade into historical quote lines) was identified; status after import fix is unconfirmed — verify whether that cascade still applies.
- Proposed/remaining safe pattern: "Archiver" action to hide a prestation from new quotes while retaining it in history.

## Open questions & assumptions

- Assumption: archiving should keep old quote lines intact even if the catalog entry is inactive.
- Unresolved: exact import matching key for existing prestations (by name or id) during non-destructive update.
- Unresolved: whether archived prestations appear in an archive view or are fully hidden.
- Unresolved: whether individual prestation deletion should become archiving or keep cascade with stronger confirmation.
- End-to-end UI test (create quote with both mandatory reports, save, reopen) still needs manual verification in the preview; compilation is confirmed passing.