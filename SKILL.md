---
name: documentation-writer
description: Write and edit end-user product documentation — how-to guides, concept pages, reference tables, troubleshooting, and quickstarts for an app, service, or SaaS product. Use this skill whenever the user asks for help writing, drafting, filling in, expanding, restructuring, or reviewing documentation or docs pages, including phrasings like "help me write the documentation for...", "write a docs page about...", "fill in this stub", "expand these topics", "document this feature", or "review my docs". Also use it when the user is editing Markdown or MDX content in a docs site (Starlight, Astro, Docusaurus, Mintlify, VitePress, or plain Markdown), or mentions a style guide, doc structure, sidebar navigation, or docs tone and consistency — even if they don't say the word "documentation" or name this skill. It also has an interview mode for capturing a lot at once: use it when the user says "interview me", "let me brain dump", "I'll tell you everything about these features", "ask me questions about the product", or otherwise starts explaining how several features work so they can be written up — and when they want to know which pages exist, what needs a new page, or where the docs are missing detail or steps.
metadata:
  version: "1.1.0"
---

# Documentation writer

Write pages that let a reader finish their task without asking the person who built the thing.

This skill is for **end-user product documentation** — someone using an app to get a job done. If
the reader is a developer integrating an API, SDK, or CLI, the same principles apply but the
emphasis shifts to exact interface contracts; weight reference material accordingly.

## Start with the project profile

Before writing, look for a **docs profile** — a short file recording what has already been
established about this product and its docs: `.claude/docs-profile.md`, `docs-profile.md`, or a
documentation section in `CLAUDE.md` / `AGENTS.md`.

If one exists, read it. It holds the product's vocabulary, page inventory, and conventions, and it
is the difference between writing that fits the site and writing that reads like a bolt-on.

**If none exists, establish the profile before drafting** — by inspecting the repo and asking the
user — and offer to save it so the next session starts informed. `references/profile-template.md`
has the structure and the questions worth asking.

What to derive from the repo yourself, without asking:

- The docs framework, from `package.json` and the config file. This decides which components are
  available and how navigation works.
- The page inventory and folder structure under the content directory.
- How navigation is defined — a sidebar array in config, file-system order, or a separate nav file.
- Existing conventions: frontmatter fields in use, heading style, spelling, how UI labels are
  marked up. Read two or three finished pages; match what you find.

What to ask the user, because the repo cannot tell you: who the reader is, what the product's own
terms are, and any behaviour you plan to describe.

## Facts you do not have

**The product is usually not in the docs repo.** A docs site is Markdown and a static-site
generator; the application it documents typically lives elsewhere. Check — if the source is
available, read it, and prefer it over any secondhand description.

When it isn't, this becomes the defining constraint: **any specific claim about the product is a
guess unless the user gave it to you, you read it in the source, or you saw it on screen.** A
confidently written wrong procedure is worse than no page — the reader follows it, it fails, and
they stop trusting the docs.

So before drafting anything with real steps in it:

- **Check whether the application repo is reachable on disk**, and read it if so. The profile should
  record the path. Code settles a large share of documentation questions — URLs, status names, field
  requirements, the exact text on a button — far more reliably than memory does.
  `references/verifying-against-source.md` covers what to read, per stack, and what code cannot
  settle. Read it whenever a source repo is available.
- Ask the user. Short, specific questions get short, specific answers. "What are the entry statuses,
  and what moves an entry between them?" beats "tell me about entries."
- Ask for a screenshot of the screen you are describing, and read the labels off it verbatim.
- Reuse what is already documented on the site, if it has been verified.
- If the app is running locally and you have browser tools, look at it.

Where a fact is missing and you cannot get it, leave a visible marker instead of inventing
plausible detail:

```md
<!-- TODO: confirm which roles can delete a source -->
```

Then surface it in your summary. Never smooth over a gap with a reasonable-sounding sentence.

Distinguish the two kinds of confirmed, because they carry different weight: "the enum lists five
statuses" is verification, "you told me there are five" is testimony. Both beat a guess.

What you can write without asking: the shape of the page, how concepts relate, navigation and
cross-links, and anything already recorded in the profile.

## Getting the content out of the user's head

The hard part of documentation is rarely the prose — it is that the facts live in one person's head
and nobody has ever written them down. When the user is starting a whole area from scratch, or the
profile has more gaps than content, run an interview before drafting anything.

### Interview mode

When the user wants to brain-dump across **several features or sections at once** — "let me tell you
everything about X, Y and Z", "interview me", "I'll dump and you sort it out" — run the workflow in
`references/interview-mode.md`. Read it before you start.

The shape: map the existing pages first, invite one uninterrupted dump, then break what you heard
into atomic items and route each one — to an existing page, to a new page, to an edit, or to the
profile. Show the routing table and the gap report **before writing any page**: what is ready to
draft, where detail is missing, where a task was described with no steps, and which sections the
dump didn't touch at all. Then ask the blocking questions in one numbered pass.

Fixing a routing table costs the user a minute. Fixing five drafted pages costs an afternoon.

Offer this proactively when you can see a site full of stubs and the user starts telling you how a
feature works — that is the moment to capture everything, not just the page in front of you.

### Working with doc-coauthoring

**If the `doc-coauthoring` skill is available, it complements this.** It is built for the same
elicitation problem, and two of its stages add something interview mode above does not:

- **Its Stage 1, context gathering** — meta-questions about reader, purpose, and constraints before
  the dump begins. Worth borrowing at the top of an interview when the profile is empty, since those
  answers shape everything after. Interview mode then handles the routing, which Stage 1 does not.
- **Its Stage 3, reader testing** — hand the finished page to a fresh Claude with no context and
  have it attempt the task. Unusually effective on procedures: a reader with no shared context finds
  every unstated prerequisite and every step that assumed you knew where you were. Worth doing on
  any page describing a task that matters.

Its Stage 2 (brainstorm 5–20 options per section, then curate) is sized for one long document such
as a spec or proposal. A docs site is many small pages, so apply it per page only where the page is
substantial and genuinely uncertain in scope. For a 300-word how-to it is overhead — and for a
multi-feature dump, interview mode's routing table does the equivalent job better.

Keep the division of labour clear: that skill decides **what is true and what to say**; this one
decides **what shape it takes on this site** — which pages exist, what goes where, how it is worded,
and where it slots into navigation.

If `doc-coauthoring` isn't available, nothing is lost — interview mode covers the elicitation, and
you can reader-test a page yourself by rereading it as someone who has never seen the product and
listing every point where you'd be stuck.

## Choose the page's job

Give each page one primary job. Most end-user pages are one of four kinds:

**Task** — the reader wants to do a specific thing. Usually the bulk of a site. Prerequisites, then
numbered steps, then how to confirm it worked.

**Concept** — the reader needs to understand something before the tasks make sense. No steps.

**Reference** — exact values the reader looks up rather than reads: statuses, roles and permissions,
field formats, limits. Tables, not prose.

**Troubleshooting** — starts from what the reader observes, not from the cause. "The import failed"
is a symptom; "How import processing works" is a concept page.

A page trying to be two of these is usually two pages, or one page with the reference part in a
table at the end. When a concept keeps intruding on a task page, that concept has earned its own
page and a link.

Create only the pages the reader needs. Not every request becomes a documentation set.

## Working from a stub or an outline

Docs sites often carry placeholder pages — a title, a `Content to come.` description, and a list of
topics. Read that shape correctly: **the bullets are the author's outline**, a commitment about what
the page owes the reader. Cover every one. Group them the way a reader needs them, not the order
they were jotted down, and don't turn each bullet into a heading by reflex.

Placeholder frontmatter must change too. A `description` left as `Content to come.` leaks into
search results, social previews, and any generated `llms.txt`. Replace it with one sentence saying
what the reader gets from the page.

If a bullet names something you have no facts about, that is a question for the user, not a gap to
fill.

## Write the page

Open with what the page is for and who needs it, in a sentence or two. No throat-clearing — the
reader arrived from a search or the sidebar and wants to know within a line whether they are in the
right place.

Then:

- **Second person, active voice, present tense.** "Select **Import**", not "The Import button should
  be selected" or "we will now import".
- **Sentence case headings**, phrased as the reader's goal. "Import a source", not "Source Importing"
  or "How To Import Sources".
- **Prerequisites and permissions before the steps**, not inside step 4 where the reader hits them
  too late. If a task needs an admin role, say so at the top.
- **One action per step**, starting with the verb. Where the reader can't tell whether it worked,
  say what they should see.
- **Bold for UI labels**, exactly as they appear on screen. Code font for filenames, values, flags,
  and text the reader types.
- **Say what a thing is before what to do with it**, when the reader might not know.
- **One term per concept**, forever. Pick it, record it in the profile, never vary it.
- **Cut** promotional language, "simply", "just", "easy", and fake certainty. If a step is fiddly,
  the honest move is to say what usually goes wrong.

Link generously rather than re-explaining: one maintained explanation per topic, everything else
links to it. Use descriptive link text — "see [how confidence is calculated](/x/)", never "click
[here](/x/)". Duplicated procedures rot at different rates; a link cannot.

Follow the project's own style where it differs from the guidance here or in the style guide — the
reader's consistency matters more than any external standard.

## Reference material

- `references/style-guide-essentials.md` — **read this one.** The rules that apply on nearly every
  page — voice, grammar, headings, lists, procedures, UI elements, links — in about two pages. It is
  enough to write a good page without loading anything else.
- `references/style-guide.md` — the full standard (~1300 lines, Google developer documentation
  style guide). **Don't read it end to end**, and don't reach for it by default. Go to it when the
  essentials don't cover the question, or you need the reasoning behind a rule: voice and tone (§3),
  accessibility (§4), global audience (§5), inclusive language (§6), language and grammar (§7),
  capitalization (§8), abbreviations (§9), punctuation (§10), text formatting (§11), headings (§12),
  lists (§13), procedures (§14), links (§15), code in text (§16), UI elements (§17).
- `references/starlight-components.md` — component picker and syntax for Starlight sites: asides,
  steps, tabs, cards, badges. **Read only if the project uses Starlight.** It also covers the
  `.md` → `.mdx` rule, which silently breaks components if missed.
- `references/profile-template.md` — the structure of a docs profile and the questions to ask when
  building one.

The style guide specifies American English. Many products don't use it. Project spelling wins —
match what the reader sees on screen, and record the choice in the profile.

## Verify before you report

Run the site's build. It catches broken internal links, invalid frontmatter, and MDX syntax errors:

```bash
npm run build     # or: npx astro build
```

For anything visual — a new component, a restructured page — look at it in the dev server. Check the
project's instructions first; some repos require a specific command.

Then check what a build cannot:

- Does the page appear in the navigation, in the right group and position? A page missing from the
  sidebar still builds and is still reachable by URL — it is simply invisible, with no warning.
- Do internal links go where they claim?
- Is every UI label spelled exactly as the product spells it? Where a source repo is available,
  grep it rather than trusting recall.
- Does every documented URL appear in the app's route list?
- Is one term used consistently, or did it drift halfway down the page?

## Report honestly

Say what you wrote, what you verified, and — most importantly — **what you could not confirm.** List
every `TODO` marker and the question behind it, so the user can clear them in one pass.

Do not call a page complete when it contains invented behaviour, and do not call a procedure correct
when nobody has run it. The gap between "documented" and "true" closes only when a human checks, so
make it obvious which parts are still waiting on that.
