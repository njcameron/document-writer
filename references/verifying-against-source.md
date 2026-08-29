# Verifying against the source

How to turn "I can't confirm that" into "I checked" when the application lives in a repo of its own.

Most docs sites sit beside the thing they document rather than inside it. If the application repo is
reachable on disk, the central constraint in SKILL.md — *any specific claim is a guess unless the
user gave it to you* — loosens considerably. Code can answer a large share of documentation
questions, and answer them more reliably than memory.

Record the paths in the docs profile so this isn't rediscovered every session.

## What code can and cannot settle

Be clear-eyed about the boundary, because over-trusting extracted facts is its own failure mode.

| Code answers well | Code answers badly |
|---|---|
| Does this URL exist? | Can a given reader reach it? |
| What are the exact status names? | What moves a record between states, and who may do it? |
| What is this object called internally? | What should a customer call it? |
| What does this button say? | Why would someone press it? |
| Which fields are required? | Which ones matter in practice? |
| What are the limits and defaults? | What happens when someone hits one? |

The left column is verification. The right column still needs the person who built it. A page built
only from the left column is accurate and useless.

## Two repos, two jobs

Where a marketing site also exists, the two answer different questions and both are worth wiring up:

- **The application repo** — ground truth for anything mechanical: URLs, statuses, field names, UI
  labels, roles. Use it to *check* claims.
- **The marketing site** — the product's own positioning: what problem it solves, who for, and the
  vocabulary customers are already reading. Use it to *frame* pages and to keep docs terminology
  aligned with what sales says. It is not a source of truth about behaviour — marketing copy
  describes intent, and drifts from the build.

Where they disagree about what something is called, the application wins for procedures (the reader
is looking at the screen) and marketing wins for concepts (the reader arrived with those words).
Record the resolution in the profile rather than deciding again each time.

## Rails apps

Rails is unusually good at this: convention means the facts sit in predictable places.

Generate a snapshot with the bundled script and commit it:

```bash
scripts/extract-rails-facts.sh /path/to/app > .claude/product-facts.md
```

It collects reader-facing URLs, enum vocabularies, the object model, and a pointer into the i18n
file. Committing it matters as much as generating it — re-running later gives a **diff**, which is
how you notice the product changed under the docs. A status renamed in a migration is invisible
until something compares the two.

Where to look when the snapshot isn't enough:

| Question | Where |
|---|---|
| Does this path exist? | `bin/rails routes`, or the snapshot |
| What are the states? | `enum` declarations in `app/models/*.rb` |
| What is this button called? | `config/locales/*.yml`, then `app/views/**/*.erb` |
| What fields exist, and which are required? | `db/schema.rb`, plus `validates` in the model |
| Who can do what? | `app/policies/`, `ability.rb`, or `before_action` filters |
| What does the user actually click? | `test/system/`, `spec/system/`, `spec/features/` |
| What does a notification say? | `app/mailers/`, `app/views/*_mailer/` |

**System and feature tests are the most underused source.** They are executable user journeys —
someone already wrote down the exact sequence of clicks and the exact text expected on screen. When
a procedure needs verifying, a system test covering it is better evidence than reading a controller.

Two Rails-specific traps:

- **Internal names are not reader names.** A `knowledge_base_item` model may be an "entry" to
  customers. That is a legitimate rename, not an inconsistency — but decide it once and put it in
  the profile's vocabulary table, or half the pages will drift back to the internal word.
- **Two models can describe one reader-facing idea.** Multi-tenant apps often carry both an
  `account` and an `organization`. Find out which one the reader's word maps to before writing about
  either.

Also read the app's own `CLAUDE.md`, `README.md`, or `docs/` if present. Someone has usually already
written down the architecture and the vocabulary.

## Other stacks

The same approach transfers; only the filenames change.

- **Django** — `urls.py` for routes, `models.py` for choices and fields, `admin.py` for what staff
  see, templates for labels.
- **Laravel** — `routes/web.php`, Eloquent models and enums, `lang/` for strings, `app/Policies/`.
- **Next.js / Remix** — the file-system router for URLs, schema or Prisma models for shape, i18n
  files or JSX for labels.
- **Any stack** — an OpenAPI spec, a GraphQL schema, or a generated client is authoritative for an
  interface, and usually more current than prose.

If the app runs locally and browser tools are available, the last resort is also the most direct:
open the screen and read it.

## Keep it honest

An extracted fact is still only as fresh as the extraction. Date the snapshot, note the commit it
came from where that's easy, and re-run it before a documentation push. When a claim rests on a
snapshot rather than on something the user confirmed, that is worth saying — "the enum lists five
statuses" is a different kind of confidence from "you told me there are five".
