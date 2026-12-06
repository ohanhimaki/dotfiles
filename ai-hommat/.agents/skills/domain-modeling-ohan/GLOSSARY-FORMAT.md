# Domain glossary fallback format

Use this format only when the target project has no established domain-artifact convention. An explicit project instruction or an existing glossary or conceptual-model format takes precedence.

## Structure

Use the business language for the title, headings, definitions, and labels. For a Finnish-speaking business with English code terminology:

```md
# {Kontekstin nimi}

{Yhden tai kahden virkkeen kuvaus kontekstista ja sen tarkoituksesta.}

## Käsitteet

**Tilaus**:
Asiakkaan tekemä sitova pyyntö tuotteiden toimittamisesta.
_English/code_: `Order`
_Vältä_: Ostos, tapahtuma

**Asiakas**:
Henkilö tai organisaatio, joka tekee **Tilauksen**.
_English_: Customer
_Code_: `CustomerAccount`
_Vältä_: Käyttäjä, tili
```

Use `_English/code_` when the English domain term and code term are identical. Use separate `_English_` and `_Code_` lines when the identifier differs. Omit a line that would add no information. For another business language, use equivalent labels in that language.

## Rules

- **Be opinionated.** Pick one canonical business term and one canonical English/code counterpart for a concept. List rejected alternatives under the localized equivalent of `_Avoid_`.
- **Keep definitions tight.** One or two sentences max. Define what the concept is, not what it does.
- **Use the business language as primary.** Definitions and cross-references use the term people use in domain discussions. The English/code fields bridge that term to implementation vocabulary.
- **Confirm translations.** Propose a pair when needed, but do not silently canonize an uncertain translation or code mapping.
- **Bold other glossary terms inside a definition.** Let the sentence around them describe how the concepts relate.
- **Only include domain-specific terms.** General programming concepts do not belong even if the project uses them extensively.
- **Group terms under subheadings** when natural clusters emerge. A flat list is fine when all terms belong to one cohesive area.

## Single- and multi-context fallbacks

For a single bounded context, propose one `GLOSSARY.md` at the target repository root.

For multiple bounded contexts, propose a root `GLOSSARY-MAP.md` that points to each context's glossary and records their relationships:

```md
# Glossary Map

## Contexts

- [Ordering](./src/ordering/GLOSSARY.md): receives and tracks customer orders
- [Billing](./src/billing/GLOSSARY.md): generates invoices and processes payments

## Relationships

- **Ordering → Billing**: Ordering emits `OrderPlaced`; Billing consumes it to generate an invoice
```

If a map already exists, read it to find the owning context. If only a root glossary exists, treat the repository as a single context unless stronger evidence says otherwise. If neither exists, propose the smallest suitable structure and wait for acceptance before creating it.
