# Style essentials

The rules you need on nearly every page, condensed from `style-guide.md` (Google developer
documentation style guide, CC BY 4.0).

Project style beats everything here. Where the product's own docs already do something
consistently, match them.

**Escalate to `style-guide.md` when** you need the reasoning behind a rule, or you hit something
this page doesn't cover: accessibility (§4), global audience and translation (§5), inclusive
language (§6), abbreviations (§9), punctuation detail (§10), tables, images, or the full UI
terminology list (§17).

## Voice

Conversational, friendly, respectful. A knowledgeable colleague who understands what the reader is
trying to do — not a pedant, not a marketer, not a comedian. The reader may be in a hurry.

Calibration:

| Too informal | About right | Too formal |
|---|---|---|
| The easy way to grab someone's digits! | To get the user's phone number, call `user.phoneNumber.get`. | The telephone number can be retrieved via the simple expedient of the `get` method. |

Cut on sight: *simply*, *just*, *easy*, *quickly* (in a procedure), *please*, *please note*, *at
this time*, *let's*, exclamation marks, buzzwords, pop-culture references, figurative language,
cuteness. Don't pre-announce what you're about to say.

If a sentence won't come, ask "what am I trying to say?" — the answer is usually the sentence.

## Grammar

**Second person.** *You*, never *we* or *our*. Use *user* only for the user of something the reader
is building. Imperative for instructions; *you* is implied.

**Active voice.** Make it clear who acts. "Send a query to the service. The server sends an
acknowledgment" — not "The service is queried, and an acknowledgment is sent." Passive is fine to
emphasise the object (*The file is saved*), to de-emphasise the actor (*Over 50 conflicts were
found*), or where the actor doesn't matter.

**Present tense.**

**Condition before instruction**, so the reader can skip what doesn't apply:

| Recommended | Not recommended |
|---|---|
| For more information, see [link]. | See [link] for more information. |
| To delete the document, click **Delete**. | Click **Delete** if you want to delete the document. |

## Headings

Sentence case. No terminal period. Descriptive and unique — readers navigate by them.

- **Task heading**: bare infinitive. "Create an instance", not "Creating an instance".
- **Concept heading**: noun phrase, not starting with an *-ing* verb. "Migration to the cloud", not
  "Migrating to the cloud". (*Billing*, *Pricing* and similar are fine — no alternative exists.)
- **Optional section**: prefix `Optional:`, don't suffix "(optional)".

One `h1` per page. Don't skip levels. Don't number headings, put links in them, or leave one with no
content under it. Avoid code items in headings; if unavoidable, add a descriptive noun.

Introducing subsections: "the following sections", never "this section" or "these sections".

## Text formatting

- **Bold** — UI element names and run-in headings. Nothing else.
- *Italic* (`_underscores_`) — introducing or defining a term, words as words, full-length work
  titles, mathematical and version variables. Sparingly; usually the wording should carry emphasis.
- `Code font` — filenames, commands, flags, fields, methods, values, and text the reader types.
- Underline — link text only.
- Never override fonts, sizes, or colours inline.

## Lists

Numbered when sequence matters; bulleted when it doesn't; description lists for term/definition
pairs. Never a list of one item. Use a table instead when items have several properties each.

Introduce with a **complete sentence**, not a fragment the items complete:

| Recommended | Not recommended |
|---|---|
| Use **Submit** for any of the following purposes: | Use **Submit** to: |
| To get the driver, follow these steps: | To get the driver: |

Colon if the list follows immediately; period if something intervenes. Capitalise each item. End
each with a period, except single words, items with no verb, items entirely in code font, and items
that are entirely link text. Keep items parallel in structure.

## Procedures

State prerequisites and permissions **before** the steps.

Within a step, in this order: the action, then the command, then any placeholders, then further
explanation, then output, then the result in a separate paragraph.

- **Start with an imperative verb.** One action per step. Complete sentences, parallel structure.
- **Location before action.** "In the editor, click **File > New**", not "Click **File > New** in
  the editor." Restate the location in each procedure.
- **Purpose before action.** "To start a new document, click **File > New**." If the "To…" form
  could make a required step look optional, use the colon form: "Sort the data by date: click…".
- **Action first, result second**, same paragraph. "Click **Run**. The results appear."
- **`Optional:`** prefix for optional steps.
- Combine sequential menu selections with angle brackets: **File > New > Document**.
- Include **Enter** in the step that requires it, rather than as a separate step.
- Don't say "run the following command" — say what the command does.
- Don't use keyboard shortcuts as the instruction, or directional language ("below", "above") —
  say "the preceding diagram".
- Give one way to do the thing: the shortest that works for everyone. Don't repeat a procedure
  across pages; link to it.

Single-step procedure: one sentence as a bulleted item, not a one-item numbered list.

## UI elements

**Describe the goal, not the widget**, where the UI is obvious: "Refresh the page", "Expand
**Advanced options**". Be explicit when the point is to walk the reader through an unfamiliar
screen.

Bold every UI name, cased **as the label appears** — but use sentence case if the label is
all-caps or the product is inconsistent. Don't bold product or feature names unless they name a
thing on screen. Don't wrap UI names in quotes.

**Never use a UI name as a verb or noun:**

| Recommended | Not recommended |
|---|---|
| In the **Name** field, enter an account name. | **Name** the account. |
| To save the settings, click **Save**. | **Save** the settings. |

Correct words for things: **window**, **page**, **dialog** (not "pop-up"), **pane**/**panel**,
**section**, **menu** and **command** (not "drop-down", not "menu item"), **navigation menu**,
**toolbar**, **tab**, **box**. No slang — no "hamburger icon".

## Links

Every link is a chance for the reader to lose their place. Where a definition or two sentences
would do, write them inline instead.

Link text must be descriptive and make sense alone — screen reader users jump link to link, sighted
readers scan for them. Rework the sentence if you must. Never "click here", "read more", or a bare
URL. Link to the most relevant heading, not just the page. Avoid two links to the same place on one
page.

## Capitalisation

Sentence case for headings, titles, navigation, list items, table contents, figure captions, and
glossary definitions.

Don't capitalise for emphasis or to signal that a word is a special term — a reader new to the
domain won't notice. No all-caps except official names, always-capitalised abbreviations, and code.
Lowercase after a colon unless a proper noun, heading, quotation, or a label such as *Note*.

Don't name casing styles ("camel case", "snake case") — they don't translate. Describe the format
and give an example.

## Spelling

The full guide specifies American English. Many products don't use it. **Match the product's own
UI**, record the choice in the docs profile, and apply it consistently.
