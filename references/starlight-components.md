# Starlight components

The components Starlight ships, and when each one earns its place.

Source: https://starlight.astro.build/components/using-components/

## Contents

1. [The .md / .mdx rule](#the-md--mdx-rule)
2. [Choosing a component](#choosing-a-component)
3. [Aside](#aside)
4. [Steps](#steps)
5. [Tabs](#tabs)
6. [Card and CardGrid](#card-and-cardgrid)
7. [LinkCard](#linkcard)
8. [LinkButton](#linkbutton)
9. [Badge](#badge)
10. [Icon](#icon)
11. [Code](#code)
12. [FileTree](#filetree)
13. [Restraint](#restraint)

## The .md / .mdx rule

Components only work in `.mdx` files. Docs sites often start out entirely in plain `.md`, so **using a
component may mean renaming the file first**:

```bash
git mv src/content/docs/section/page.md src/content/docs/section/page.mdx
```

Nothing else changes — a sidebar defined in `astro.config.mjs` refers to pages by slug, not
by file extension, so the entry stays `{ slug: "section/page" }`.

Then import what you use, at the top of the file below the frontmatter:

```mdx
---
title: Import a source
description: Add a document so the product can draw answers from it.
---

import { Aside, Steps } from '@astrojs/starlight/components';
```

Import only the components that page actually uses. An unused import is a build warning and a hint
that the page was copied from somewhere else.

If a page is fine as prose and a list, leave it as `.md`. Renaming a file to `.mdx` to add one
decorative card is a bad trade.

## Choosing a component

| The reader needs | Use | Not |
|---|---|---|
| A warning about data loss or an irreversible action | `<Aside type="danger">` | Bold text |
| A caveat that would derail them if missed | `<Aside type="caution">` | A parenthetical |
| A shortcut or a nicety | `<Aside type="tip">` | A "Pro tip:" prefix |
| Context that is useful but skippable | `<Aside type="note">` | A footnote |
| To perform an ordered procedure | `<Steps>` | A bare `1. 2. 3.` list |
| To do the same job on two platforms or surfaces | `<Tabs>` | Two stacked sections |
| To pick between sibling pages | `<CardGrid>` of `<LinkCard>` | A bullet list of links |
| One prominent next step | `<LinkButton>` | A link in a sentence |
| To see a status value inline | `<Badge>` | Quote marks |

## Aside

Secondary information beside the main flow. Four types: `note` (default), `tip`, `caution`,
`danger`. Each has a colour, an icon, and a default title. Override the title where the default is
too generic.

```mdx
<Aside type="caution">
Re-importing a source rebuilds everything derived from it. Existing records keep their status, but
their supporting data is regenerated.
</Aside>

<Aside type="danger" title="This cannot be undone">
Deleting a record removes it from everything that references it.
</Aside>
```

Asides interrupt. That is the point, and also the cost — a page with five of them has none, because
the reader learns to skip the coloured boxes. One or two per page. If a warning applies to a single
step, put it inside that step rather than at the top of the page, where the reader has no context
for it yet.

## Steps

Wraps a standard Markdown ordered list and styles it as a visually distinct sequence.

```mdx
<Steps>

1. Open **Sources** in the left navigation.

2. Select **Import source** and choose your file.

   Supported formats appear in the file picker.

3. Wait for processing to finish.

   The source shows as **Ready** when processing finishes.

</Steps>
```

The blank lines matter — both around the list and between steps with sub-content. Without them the
Markdown parser will not treat the indented paragraphs as part of the step.

Use `<Steps>` when the order is load-bearing and the reader is following along in the app. A
three-item list of things to know is not a procedure; leave it as a plain list.

## Tabs

Equivalent alternatives where the reader needs exactly one. The usual fit is the same job done on two
surfaces — a web app versus a browser extension or a CLI.

```mdx
<Tabs syncKey="surface">
	<TabItem label="Web app">
		Steps for the app.
	</TabItem>
	<TabItem label="Browser extension">
		Steps for the extension.
	</TabItem>
</Tabs>
```

`syncKey` links tab groups across the whole site: a reader who picks "Browser extension" on one page
sees it preselected everywhere else using the same key. Use one shared key per axis of choice so
this works — don't invent a new key per page.

Tabs hide content. Never put a required step in one tab and its consequence in another, and don't
use tabs for content the reader needs to compare side by side — that is a table.

## Card and CardGrid

`<Card>` is a titled box with an optional icon. `<CardGrid>` lays several out in columns.

```mdx
<CardGrid>
	<Card title="Sources" icon="document">
		The documents your answers are drawn from.
	</Card>
	<Card title="Knowledge base" icon="information">
		Approved answers, reused across requests.
	</Card>
</CardGrid>
```

Cards suit landing and hub pages, where the reader is choosing a direction. Inside a procedure they
are noise. `<CardGrid stagger>` offsets alternate columns — designed for full-width splash pages, so
skip it in the narrower docs column.

## LinkCard

A prominent navigational link with a title, an `href`, and an optional `description`.

```mdx
<LinkCard
	title="How answers are chosen"
	href="/concepts/how-answers-are-chosen/"
	description="Where an answer comes from, and why the product picked it."
/>
```

Use a `<CardGrid>` of `<LinkCard>`s where a section page needs to route readers onward. Prefer a
plain inline link in running prose — a card mid-paragraph breaks the sentence.

## LinkButton

One clear call to action. `variant` is `primary` (default), `secondary`, or `minimal`.

```mdx
<LinkButton href="/get-started/">Get started</LinkButton>
```

At most one primary button per page. Two primary buttons is no primary button.

## Badge

Small inline status or category marker. `variant` is `note`, `danger`, `success`, `caution`, or
`tip`; `size` is `small`, `medium`, or `large`.

```mdx
A new record starts as <Badge text="Draft" variant="note" /> until someone approves it.
```

Genuinely useful for any product with a real status vocabulary. Use a badge when naming a state the
reader sees in the UI, and keep the variant-to-state mapping consistent across every page — record
it in the docs profile.

## Icon

Renders one of Starlight's built-in icons. `name` is required; add `label` when the icon carries
meaning on its own, so screen readers announce it.

```mdx
<Icon name="approve-check" label="Approved" />
```

A decorative icon needs no label. An icon standing in for a word does.

## Code

Renders syntax-highlighted code from a variable — for content fetched or built at runtime. For code
you are simply writing out, a fenced code block is better; always give it a language.

End-user documentation for a web app often needs no code at all. Import formats and API examples are
the usual exceptions.

## FileTree

Displays a directory structure. Rarely relevant for end-user docs — it suits repository layouts. The
plausible use is illustrating the shape of an import bundle.

## Restraint

The default page is prose, headings, and lists. Reach for a component when it does a job that plain
Markdown does badly: warning, sequencing, branching, routing, labelling state. A page dense with
components is harder to scan than one written plainly, and every component is another thing to keep
correct when the product changes.
