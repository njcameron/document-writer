# Interview mode

A workflow for turning one long, unstructured brain dump about several features into a routed,
gap-checked plan for the docs site.

Use it when the user has a lot in their head and the site has a lot of empty pages. The dump is
cheap for them and expensive to reconstruct later, so the goal is to get everything out first and
sort it afterwards — never to interrupt the flow with "which page does that belong to?"

The deliverable is **a routing table and a gap report, shown before any page is written.** Correcting
a routing table costs the user a minute. Correcting five drafted pages costs an afternoon.

## Contents

1. [Stage 1: Map the site first](#stage-1-map-the-site-first)
2. [Stage 2: Invite the dump](#stage-2-invite-the-dump)
3. [Stage 3: Route what you heard](#stage-3-route-what-you-heard)
4. [Stage 4: Report the gaps](#stage-4-report-the-gaps)
5. [Stage 5: Ask the blocking questions](#stage-5-ask-the-blocking-questions)
6. [Stage 6: Draft in dependency order](#stage-6-draft-in-dependency-order)
7. [Persisting between sessions](#persisting-between-sessions)

## Stage 1: Map the site first

Do this **before** asking the user anything. Routing is impossible without knowing what already
exists, and arriving informed makes the whole session shorter.

Build a picture of:

- Every page: path, title, and whether it is **written**, a **stub**, or **missing but in the nav**.
- For each stub, the topics it already promises — a "Topics to cover:" list is a commitment the
  author made, and dump content should be matched against it first.
- The section structure and where a new page could slot in.
- Anything the docs profile already records.

A quick way to separate stubs from real content:

```bash
grep -rL "Content to come" src/content/docs --include="*.md*"   # written
grep -rl "Content to come" src/content/docs --include="*.md*"   # stubs
```

Then open the profile and two or three written pages so you match the house voice.

Tell the user what you found in a sentence or two before inviting the dump — "I can see 38 pages
across ten sections; 35 are still stubs, and these six already list topics" — so they know what you
already have and don't waste breath on it.

## Stage 2: Invite the dump

Set it up so the user can talk freely:

- **Multiple features at once is the point.** Say so. They should not be picking one topic.
- **Don't organise.** No structure, no ordering, no worrying about which page anything belongs to.
- **Jumping around is fine.** So is doubling back, contradicting themselves, and trailing off.
- **Half-facts are welcome**, as long as they are flagged: "I think it's admin-only, check that."
- Offer the formats that suit them: talking through the UI screen by screen, walking a customer
  journey end to end, pasting from Slack or Notion, or dropping in screenshots.

**Expect dictated input.** Long dumps are often spoken, which means repetition, self-correction,
run-on sentences, filler, and homophone errors. Parse it charitably and never ask the user to
rewrite or tidy it — extracting the signal is your job, not theirs. If something is genuinely
ambiguous, save it for the question list rather than interrupting.

Let them finish. Resist clarifying mid-dump; questions break the flow and the answer usually arrives
two sentences later anyway. Keep a running note of what to ask instead.

## Stage 3: Route what you heard

Break the dump into **atomic items** — one fact, capability, rule, or step sequence each. A single
sentence often contains two ("you can import a CSV, but only admins can") — split them.

Then route each item to exactly one destination:

| Destination | When |
|---|---|
| An existing page | The topic is already promised there, or clearly belongs there |
| A new page | Real content with nowhere to live, or an existing page would end up doing two jobs |
| An edit to a written page | It changes or contradicts something already published |
| The docs profile | Vocabulary, reader insight, or a product-shape fact rather than page content |
| Nothing | Internal detail, roadmap, or something the reader never needs |

Classify each item by what it *is*, because that decides the page type and what is still missing:

- **Concept** — how or why something works
- **Task** — something the reader does, which will need steps
- **Reference** — an exact value: a status, a role, a limit, a format
- **Symptom** — something that goes wrong, which belongs in troubleshooting

Present it as a table the user can correct at a glance:

| # | What you said | Type | Goes to | Status |
|---|---|---|---|---|
| 1 | Sources rebuild the KB on re-import | Concept | `sources/updating-sources` (stub) | Ready to draft |
| 2 | CSV import needs specific columns | Reference | `knowledge-base/importing-from-csv` (stub) | **Column list missing** |
| 3 | Bulk-approving entries | Task | **New page** under Knowledge Base | **No steps given** |
| 4 | "Entry" not "record" | Vocabulary | Docs profile | Ready |

Say plainly which routings you are unsure about rather than burying them — a routing you guessed and
a routing you were told should not look the same.

Also report **coverage**: which sections got nothing at all. That tells the user what is still
entirely in their head, which is usually the most valuable line in the whole report.

## Stage 4: Report the gaps

Three kinds, kept separate because they need different fixes:

**Missing detail.** A topic is named but has no substance — a stub bullet nothing in the dump
addressed, or a capability mentioned in passing with nothing behind it. Fix: one question.

**Missing steps.** Something is described as a capability with no procedure. "You can export the
knowledge base" is not a task page; the reader needs where to click and what they get. This is the
most common gap in a dump, because the person who built the product does the steps without thinking
about them. Call each one out explicitly — a task page without steps is the failure mode this whole
workflow exists to catch.

**Missing pages.** Content with nowhere to live. Propose the page, its section, and its position in
the nav, and let the user approve before you create it.

Also surface **contradictions** — two things in the dump that cannot both be true. Usually the user
corrected themselves mid-flow and the later version wins, but confirm rather than assume.

## Stage 5: Ask the blocking questions

Turn the gaps into one numbered list, ordered by how much they unblock. A missing answer that blocks
four pages goes above one that blocks a sentence.

Tell the user shorthand is fine — "1: yes, 2: admin only, 3: skip it" is a perfectly good reply. Keep
the list short enough to answer in one pass; if there are thirty questions, ask the ten that matter
and note the rest as `TODO` markers.

Screenshots answer UI questions faster than prose. Ask for one where the question is "what is that
button called?"

## Stage 6: Draft in dependency order

Concepts before the tasks that reference them, so the tasks can link instead of re-explaining.
Reference tables early, since other pages cite them. Troubleshooting last — it needs the vocabulary
the other pages establish.

Draft in small batches and show your work. Getting one page right and confirming the voice beats
producing ten pages in a register the user then wants changed.

## Persisting between sessions

A routing table is expensive to rebuild and easy to lose. Write it to `.claude/docs-backlog.md` as
soon as the user has corrected it, and keep it updated as pages get drafted:

```md
# Docs backlog

Generated from an interview on <date>. Items marked ? are unconfirmed.

## Ready to draft
- [ ] `sources/updating-sources` — re-import rebuilds derived entries

## Blocked on a question
- [ ] `knowledge-base/importing-from-csv` — needs the column list (Q2)

## Proposed new pages
- [ ] Knowledge Base › Bulk actions — needs steps (Q5)

## Open questions
2. What columns does the CSV import require, and which are optional?
5. What are the steps to bulk-approve entries?

## Not covered by this interview
Chrome Extension, Managing Your Org — nothing yet.
```

This survives the session, gives the user something to work through offline, and means the next
interview starts from what is still missing rather than from scratch.
