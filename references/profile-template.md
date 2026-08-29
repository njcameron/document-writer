# Docs profile

A docs profile records what has been established about a product and its documentation, so it isn't
re-derived — or re-asked — every session. Save it at `.claude/docs-profile.md` in the docs repo (or
as a documentation section in `CLAUDE.md` / `AGENTS.md`, if the project prefers one file).

Build it once, early, then keep it current as decisions get made. It is most valuable for the things
no amount of repo-reading reveals: who the reader is, which of two near-synonyms is the real term,
and which overlaps between pages are deliberate.

## Deriving what you can

Before asking the user anything, get these from the repo:

| What | Where |
|---|---|
| Framework and version | `package.json`, the config file |
| Content location | `src/content/docs/`, `docs/`, `content/` |
| Page inventory | list the content directory |
| Navigation model | sidebar array in config, file-system order, or a separate nav file |
| Frontmatter fields in use | read two or three finished pages |
| Spelling, heading style, UI-label markup | the same finished pages |

Only bring the user questions the repo can't answer. Arriving with "I can see ten sections and that
you use British spelling — who is the reader, and is it *entry* or *record*?" is a much better use
of their time than a blank interview.

## Questions worth asking

**The reader.** Who are they, what is their job, what do they already know, and what pressure are
they under? This decides the whole register. Someone debugging at 2am needs something different
from someone evaluating the product.

**The shape of the product.** What are the three to six core objects, and how do they relate? Which
two are most often confused? That confusion is usually where the docs earn their keep.

**Vocabulary.** For each core object, the one word to use and the tempting alternatives to avoid.
Include the product's own shorthand and whether it belongs in prose or is note-taking only.

**Spelling and conventions.** British or American; how UI labels are written; anything the project
does differently from the style guide.

**Deliberate overlaps.** Where two pages cover related ground on purpose, and which one holds the
maintained explanation. Without this, someone will eventually "fix" it by merging them.

**Verification.** How to check a claim about behaviour — is there a staging environment, a person to
ask, screenshots?

## Template

```md
# Docs profile: <product>

## Status
Where the facts here came from, and what is inferred rather than confirmed.

## What it does
Two or three sentences. The job the product does, in the reader's terms.

## The reader
Who they are, what they know, what pressure they're under.

## Core objects
The three to six things the product is built around, and how they differ.
Call out the pairs that get confused.

## Vocabulary
| Use | Not |
|---|---|
| knowledge base | KB, knowledgebase |

Spelling: British / American. UI labels: bold, cased as shown on screen.

## Section map
| Section | Path prefix | Covers |
|---|---|---|

Deliberate overlaps, and which page owns the maintained explanation.

## Conventions
Frontmatter fields and what goes in them. How navigation is defined.
Anything a new page must be added to beyond its own file.

## Verifying behaviour
How to confirm a claim: who to ask, what environment, what evidence.

## Open questions
Unresolved TODOs, so they can be cleared in one pass.
```

## Keeping it honest

Mark clearly which parts are confirmed and which are inferred. A profile that presents guesses as
facts is worse than no profile — it launders an assumption into something a future session treats as
settled. When a section is derived from navigation labels and an outline rather than from the
product, say so at the top.
