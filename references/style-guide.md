# Developer documentation style guide

A single-file style reference for technical documentation, compiled and condensed from the
[Google developer documentation style guide](https://developers.google.com/style).
Google-specific material (the word list, product names, trademarks) is omitted.

Source content is licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

---

## Contents

1. [How to use this guide](#1-how-to-use-this-guide)
2. [Quick reference](#2-quick-reference)
3. [Voice and tone](#3-voice-and-tone)
4. [Accessibility](#4-accessibility)
5. [Global audience](#5-global-audience)
6. [Inclusive language](#6-inclusive-language)
7. [Language and grammar](#7-language-and-grammar)
8. [Capitalization](#8-capitalization)
9. [Abbreviations](#9-abbreviations)
10. [Punctuation](#10-punctuation)
11. [Text formatting](#11-text-formatting)
12. [Headings and titles](#12-headings-and-titles)
13. [Lists](#13-lists)
14. [Procedures](#14-procedures)
15. [Links and cross-references](#15-links-and-cross-references)
16. [Code in text](#16-code-in-text)
17. [UI elements and interaction](#17-ui-elements-and-interaction)

---

## 1. How to use this guide

### Reference hierarchy

Resolve style questions in this order:

1. **Project-specific style.** Exceptions and terms relevant only to your product.
2. **This guide.**
3. **Third-party references**, by question type:

| Question type | Reference |
|---|---|
| Spelling | Merriam-Webster.com; standard American spelling |
| Non-technical style | *The Chicago Manual of Style*, 17th edition |
| Technical style | Microsoft Writing Style Guide (check whether the guidance is Microsoft-specific) |

At any stage it helps to look to established usage: search your own documentation, or check a
broad corpus such as Google Ngram Viewer.

### Break the rules

These are guidelines, not rules. Depart from them when doing so improves the content. If a
hyphenated form of a term reads better in your domain, use it. Competing forms of new terms are
common, and you may have good reasons to deviate.

When you depart from the guide, be consistent throughout the document.

---

## 2. Quick reference

**Tone and content**

- Be conversational and friendly without being frivolous.
- Don't pre-announce anything.
- Use descriptive link text.
- Write accessibly.
- Write for a global audience.

**Language and grammar**

- Use second person: *you*, not *we*.
- Use active voice; make clear who performs the action.
- Use standard American spelling and punctuation.
- Put conditions before instructions, not after.

**Formatting, punctuation, organization**

- Use sentence case for titles and headings.
- Numbered lists for sequences; bulleted lists for everything else; description lists for pairs
  of related data.
- Use serial commas.
- Code-related text in code font.
- UI elements in bold.
- Unambiguous date formatting.

**Images**

- Always provide alt text.
- Provide high-resolution or vector images where practical.

---

## 3. Voice and tone

Aim for conversational, friendly, and respectful, without slang or frivolity. Casual, natural,
approachable; not pedantic or pushy. Sound like a knowledgeable friend who understands what the
reader is trying to do.

Don't write exactly the way you speak: speech is more colloquial and more verbose than good
documentation. But aim for a conversational register rather than a formal one. Don't try to be
entertaining, and don't aim for dry either. Be human, let personality show, but remember the
primary purpose is to give information to someone who may be in a hurry.

### Avoid

- Buzzwords and technical jargon.
- Cuteness.
- Figurative language, metaphors, ableist language.
- Placeholder phrases such as *please note* and *at this time*.
- Choppy or long-winded sentences.
- Starting every sentence the same way (*You can…*, *To do…*).
- Current pop-culture references.
- Exclamation marks.
- Wackiness.
- Phrasing that denigrates any group of people.
- *Let's* do something.
- *Simply*, *it's that simple*, *it's easy*, *quickly* in a procedure.
- Internet slang and abbreviations such as *tl;dr* or *ymmv*.

### Techniques

- Stuck on a sentence? Ask yourself "What am I trying to say?" The answer is usually the sentence.
- Unsure about phrasing or tone? Ask a colleague.
- Read passages aloud. Not every sentence has to sound natural spoken, but if a sentence is
  awkward or confusing when spoken, consider making it more conversational.
- Use transitions between sentences. *Though* or *This way* can de-stilt a paragraph. (*However*
  and *Nonetheless* sometimes do the opposite.)
- Even when the tone isn't landing, make sure you're communicating useful information clearly and
  directly. That's the part that matters.

### Politeness

Being polite is good; *please* in instructions is overdoing it.

| Recommended | Not recommended |
|---|---|
| To view the document, click **View**. | To view the document, please click **View**. |
| For more information, see [link]. | For more information, please see [link]. |

### Calibration

| Too informal | About right | Too formal |
|---|---|---|
| Dude! This API is totally awesome! | This API lets you collect data about what your users like. | The API documented by this page may enable the acquisition of information pertaining to user preferences. |
| The easy way to ask for someone's digits! | To get the user's phone number, call `user.phoneNumber.get`. | The telephone number can be retrieved by the developer via the simple expedient of using the `get` method on the `user` object's `phoneNumber` property. |
| Then—BOOM—just garbage-collect, and you're golden. | To clean up, call the `collectGarbage` method. | Please note that completion of the task requires the following prerequisite: executing an automated memory management function. |

---

## 4. Accessibility

Roughly 15% of the world's population has an accessibility need. Writing with accessibility in
mind improves the experience for every reader.

### General

- Don't use ableist language.
- Make sure every part of the document, including tabs, buttons, and interactive elements, is
  reachable by keyboard alone.
- Test with a screen reader. It's also a good self-editing technique.
- In HTML, use semantic tagging: `em` for emphasis, not for italics. Prefer native elements over
  custom styles.
- Avoid unnecessary font formatting; screen readers announce text modifications explicitly.
- Don't force line breaks inside sentences and paragraphs; they break under resizing and enlarged
  text.
- Avoid camel case and all caps. Some screen readers read capitals letter by letter, and some
  languages are unicase.
- Not all punctuation is read aloud. Make sure meaning survives without it, which is another
  reason to avoid exclamation marks, question marks, and semicolons where you can.
- Don't use *&* instead of *and* in headings, text, navigation, or tables of contents. It's fine
  when referring to a UI element that uses it, in space-constrained table headings and diagram
  labels, and in code.
- If a product has specialized accessibility features, document them explicitly.

### Ease of reading

- Break up walls of text. Use paragraphs, headings, and lists.
- Keep sentences short. Aim for fewer than 26 words.
- Define acronyms on first use, and again if they're used infrequently.
- Use parallel structures for similar things.
- Put the distinguishing information of a paragraph in the first sentence.
- Avoid double negatives and exceptions to exceptions.
  - Recommended: You can continue without a path.
  - Not recommended: A missing path won't prevent you from continuing.
- Left-align text. Don't center or full-justify.

### Headings

Use descriptive, unique headings and a proper hierarchy. Don't skip levels. Don't create empty
headings. Use real heading elements, not visual styling. Use a level-1 heading for the page title.

### Links

- Use meaningful link text that makes sense out of context.
- Never *click here* or *read this document*.
- Use *see* to refer to links and cross-references.
- If a link does something unexpected (downloads a file, opens a new tab, jumps within the page),
  say so.
- Avoid adjacent links; separate them with a character.

### Images

- Every image needs an `alt` attribute. Alt text should summarize the intent of the image. Purely
  decorative images get empty alt text.
- Never present new information only in an image. Always give an equivalent text explanation.
- Don't repeat images unnecessarily.
- Don't use images of text, code samples, or terminal output. Use real text.
- Prefer SVG over PNG; SVG stays sharp when zoomed.

### Video, recordings, GIFs

- Provide captions, transcripts, or descriptions.
- Make sure captions can be translated.
- No flickering or flashing elements. They can cause anything from motion sickness to seizures.

### Tables

- Introduce tables in the preceding text; not all screen readers preannounce tables.
- Use `th` for the first row and first column only.
- With both row and column headings, mark heading cells with `scope`.
- With multiple header rows, use `headers` and give headings unique IDs.
- Avoid tables in the middle of a numbered procedure.
- Don't merge cells; no `colspan` or `rowspan`.
- Don't use a table unless it's genuinely the best presentation. Tables are hard for screen
  readers.
- Don't convey new information in a table through images or symbols alone.

### Interactive elements, buttons, forms

- Introduce an interactive element (an expander, for example) in the text before it.
- Use the native `button` element for form submission.
- Label every input field with a `label` element, placed outside the field.
- Error messages should state what went wrong and how to fix it: "Name is a required field."

### UI navigation

When using angle brackets (`>`) for menu paths, add an `aria-label` so screen readers say
"and then" rather than "greater than."

### Custom CSS and JavaScript

- Respect accessible contrast ratios (4.5:1 for text).
- Don't use `visibility:hidden` or `display:none`; both hide content from screen readers.
- Avoid mouseover events; if you use them, add focus and blur equivalents.
- Make sure styled ordering and positioning matches the DOM and the reading order.

### Document rendering

Check that the document conveys everything intended without sound, using only sound, without
images, without color, using a keyboard, with screen magnification, and without punctuation.

Never use color, size, location, or other visual cues as the primary way to communicate.

- If color, an icon, or outline thickness conveys state, add a secondary cue such as a text label.
- Refer to elements by their label, not their appearance.
  - Recommended: Click **Save**. / Click **Notifications**.
  - Not recommended: Click the bell icon.
- Don't use directional language (*above*, *below*, *right-hand side*). It fails for
  accessibility and for right-to-left localization. Use *earlier*, *preceding*, or *following*.
  - Recommended: In the preceding diagram, clients run jobs on multi-team clusters.
  - Not recommended: In the diagram above, clients run jobs on multi-team clusters.
- If a UI element is hard to find, provide a screenshot.

---

## 5. Global audience

Write in US English, but assume translation and readers whose first language isn't English.

- **Localization**: adapting a product and its docs for a specific country (currencies, units).
- **Translation**: converting one language to another.
- **Internationalization**: designing to minimize localization effort.

### Clear, concise, unambiguous

**Simpler words, shorter sentences.** *Start* not *commence*. *So* not *consequently*. *Use* not
*utilize* or *leverage*. *Some* or *many* rather than *a number of*. Shorter sentences translate
better; English sentences can be shorter than their translations, so a long English sentence can
become unwieldy, cause rendering issues, and increase translation cost.

**Avoid phrasal verbs.** Substitute a simpler single verb where one exists. (*Set up*, *log in*,
and *sign in* are reasonable exceptions.)

- Recommended: This document uses the following terms.
- Not recommended: This document makes use of the following terms.

**Use modifiers carefully.** Don't stack more than two nouns as modifiers of another noun. Place
words like *only* immediately before what they modify.

- Recommended: A cloud-native DevSecOps pipeline in a hybrid environment
- Not recommended: A hybrid cloud-native DevSecOps pipeline
- Recommended: Request only one token.
- Not recommended: Only request one token.

**Active voice and present tense.** Avoid complex or uncommon verb forms.

**Words in their primary sense.** Don't use the same word to mean different things, and avoid
using the same word as both noun and verb in close proximity. Avoid directional language in
procedures.

**Helper and optional words.** Use qualifying nouns for technical keywords: *the `example.yaml`
file*, not *`example.yaml`*. Repeat a word when the redundancy improves comprehension. Keep
helper words such as *then*, *that*, and *of* that conversational English drops.

| Recommended | Not recommended |
|---|---|
| If the attribute key is not found, then the default value is returned. | If the attribute key is not found, the default value is returned. |
| …assumes that you have the following knowledge: | …assumes you have the following knowledge: |
| Identify all of the datasets. | Identify all the datasets. |
| Start the profiler, and then run the app. | Start the profiler, then run the app. |
| You can update the rules that you previously defined. | You can update the rules you previously defined. |
| If the VM has started and if you're able to connect… | If the VM has started and you're able to connect… |

**Abbreviations and pronouns.** Define abbreviations. Clarify antecedents: translators often work
with small, disconnected strings, so replace an ambiguous pronoun with the noun.

- Recommended: If you use the term *green beer* in an ad, then make sure that the ad is targeted.
- Not recommended: …make sure that it's targeted.

**Apostrophes.** Don't form plurals with *'s*. Don't use plural or possessive forms of trademarks
and product names. Avoid uncommon contractions.

### Address the reader directly

- Use *you*, not *the user* or *they*, unless referring to someone who uses the software your
  reader is building.
- Provide context; don't assume prior knowledge.
- Avoid negative constructions. Consider whether the reader needs to be told what they can't do.

### Be consistent

- Use the exact same term, with the same capitalization, for the same concept everywhere.
  Inconsistency makes translators think you mean different things, and it raises cost.
- Use standardized phrases for recurring sentences (link introductions, output introductions,
  code sample introductions).
- Use standard English word order: subject, verb, object.
- Keep the main subject and verb near the start of the sentence.
- Put the conditional clause first.
- Make list items parallel and consistently punctuated.
- Use bold and italics consistently; don't switch from italics to underlining for emphasis.

### Be inclusive

- Write dates and times unambiguously.
- Don't be culturally specific: avoid holidays, cultural practices, and sports unless they're
  globally known.
- Use a diverse set of example names.
- Avoid colloquialisms, idioms, and slang (*ballpark figure*, *back burner*, *hang in there*).
- Avoid humor; most of it doesn't translate.
- Avoid geographic assumptions such as seasons. August isn't summer everywhere.

### Images

Use screenshots and text in figures sparingly. Images don't get translated, so any new
information must be in text.

---

## 6. Inclusive language

### Gendered language

| Recommended | Not recommended |
|---|---|
| Equipment installation takes around 16 person-hours. | …16 man-hours. |
| Build AI that benefits humanity. | Build AI that benefits mankind. |

### Figurative language

Avoid idiom and metaphor: they're misread, distracting, and hard to translate. Don't use a term
in a metaphorical sense (for example, *pets versus cattle* for stateful versus stateless systems).
Use established industry terms that your audience understands.

**Ableist language.** Avoid *crazy*, *insane*, *blind to*, *cripple*, *dumb*, and similar.

| Recommended | Not recommended |
|---|---|
| Give everything a final check for completeness and clarity. | Give everything a final sanity-check. |
| There are some baffling outliers in the data. | There are some crazy outliers in the data. |
| It slows down the service, causing a poor user experience. | It cripples the service… |
| Replace the placeholder in this example. | Replace the dummy variable in this example. |

**Graphic or metaphorical language.** Prefer precise terms. Instead of *STONITH*, describe the
process for stopping an errant node. If you must mention such a term, mention it once and
de-emphasize it.

| Recommended | Not recommended |
|---|---|
| If the connection doesn't respond, check for errors. | If the connection hangs, check for errors. |
| Point to **File**, and then click **New**. | Hover over **File**, and hit **New**. |

### Diverse examples

Use varied names, genders, ages, and locations. Follow gender-neutral pronoun guidance. Avoid
US-centric holidays, practices, and sports. When writing about older adults, avoid *the elderly*,
*seniors*, *80 years young*; use *older adults* or *aging population*, or mention relative age
when it's relevant.

### Features and users

Avoid divisive framing (*native speakers* versus *non-native speakers*) and socially charged
technical terms (*blacklist*, *native* feature, *first-class citizen*), even where they're still
widely used.

**Replacing established terms.** If replacing a well-known term could confuse readers, mention the
old term once in parentheses on first use, then use the inclusive term throughout.

- Recommended: …add them to an allowlist (sometimes called a *whitelist*).
- Recommended: …a Jenkins controller (master) handles HTTP requests.

Often the better move is to rewrite rather than substitute:

- Recommended: You can allow requests from a range of IP addresses by entering a CIDR block.
- Not recommended: You can allowlist a range of IP addresses…

**Non-inclusive terms in code.** When a term is a name or keyword you can't change, minimize its
use but keep the docs clear. Don't use the term unless it's in code font. On first reference you
can name it directly, in code font, in parentheses where possible. Afterward, use the preferred
term.

- Recommended: The configuration file helps you create a parent node (which is named `master` in
  the file).
- Recommended: Start the replica by using the `START SLAVE` statement.

### Disability and accessibility

- Don't describe people without disabilities as *normal* or *healthy*. Use *nondisabled person*,
  *sighted person*, *hearing person*, *neurotypical person*.
- Research how the community you're writing about prefers to be identified. Often that means
  avoiding terms that define people by disability (*the disabled*, *a quadriplegic*) in favour of
  *people with disabilities*, *a quadriplegic person*. But many communities prefer identity-first
  language, notably autistic, blind, and Deaf communities. Capitalization conventions also vary.
- Avoid terms that project judgment: *victim of*, *suffering from*, *wheelchair-bound*. Use
  *experiencing*, *living with*, *uses a wheelchair*.
- Avoid euphemisms: *physically challenged*, *special*, *differently abled*, *handi-capable*.

---

## 7. Language and grammar

### Active voice

Use active voice: the grammatical subject performs the action. Passive voice makes it easy to omit
who is responsible, and readers then can't tell whether it's them, the server, the computer, or an
end user who should act.

- Recommended: Send a query to the service. The server sends an acknowledgment.
- Not recommended: The service is queried, and an acknowledgment is sent.
- Not recommended: The service is queried by you, and an acknowledgment is sent by the server.

**Exceptions.** Passive is fine to emphasize an object over an action (*The file is saved*), to
de-emphasize the actor (*Over 50 conflicts were found in the file*, rather than *You created over
50 conflicts*), or when the reader doesn't need to know who acted (*The database was purged in
January*).

### Second person and first person

Address the reader as *you*, not *we*, *our*, or *us*. Assume the reader is the person doing the
task. Use *user* only for the user of the software your reader is building.

| Recommended | Not recommended |
|---|---|
| The following sections describe how you can create a website. | …how we can create a website. |
| Consider adding a description to your table. | Let's add a description to our table. |
| This document shows you how to develop an app for your organization. | This document shows the user how to develop an app for their organization. |

Use the imperative for instructions; *you* is implied. It's fine in running text once you've
established who's being addressed, but consider whether it should be a formal procedure instead.

Use second person for what the reader does and third person for what the software or an end user
does. In API reference, third person states facts about programming elements; *you* tells the
reader what to do with them.

First-person plural is acceptable for the authoring organization, as long as the antecedent is
clear ("Example Organization provides A and B, but we don't provide C").

Identify who *you* is (a developer? a sysadmin?) and be consistent. Sometimes an explicit audience
sentence near the top is worth including.

### Sentence structure

Mention the circumstance, condition, or goal before the instruction, so the reader can skip
instructions that don't apply.

| Recommended | Not recommended |
|---|---|
| For more information, see [link]. | See [link] for more information. |
| To delete the entire document, click **Delete**. | Click **Delete** if you want to delete the entire document. |
| If your app is in one of the following regions, custom domains might add latency: | Custom domains might add latency if your app is in one of the following regions: |

### Present tense

Use present tense and avoid complex or uncommon verb forms.

---

## 8. Capitalization

Follow standard American English capitalization rules, plus:

- Don't capitalize unnecessarily. Before capitalizing, ask why.
- Don't rely on capitalization to convey meaning. Readers new to a domain won't catch that a
  capitalized *Pod* is a Kubernetes unit and a lowercase *pod* isn't.
- No all-uppercase, except in official names, always-capitalized abbreviations, or code that uses
  all caps.
- No camel case, except in official names or code.

### Titles and headings

Use sentence case: capitalize the first word, the first word after a colon in a subheading, and
proper nouns. Don't put a period at the end.

When referencing a title or heading from a document that follows this guide, use sentence case
even if the original uses title case, so the reference still matches after the original is
updated. When referencing a work that doesn't follow this guide, retain its original
capitalization.

### Colons

Lowercase the first word after a colon, unless it's a proper noun, a heading, a quotation, or text
following a label such as *Caution* or *Note*.

### Elsewhere

- **Figures**: sentence case for captions, labels, callouts, and other text in images and
  diagrams.
- **Glossaries and indexes**: lowercase terms unless there's a reason to capitalize; sentence case
  for definitions.
- **Hyphenated words**: at the start of a sentence or heading, capitalize only the first element,
  unless a later element is a proper noun.
- **Lists**: sentence case for items in all list types.
- **Tables**: sentence case for contents, headings, labels, and captions.

### Casing style names

Don't use names like *camel case* or *snake case*. They don't localize well and aren't
standardized. Describe the requirement and give an example instead.

- Recommended: Enter the value for the `attribute` field in the format where there are no spaces
  between words and the first letter of each word is capitalized, for example `AssertionAccount`.

---

## 9. Abbreviations

Abbreviations cover acronyms, initialisms, shortened words, and contractions. The technical
distinction between acronym and initialism rarely matters; *acronym* is fine for both.

- **Acronym**: pronounced as a word (NATO, scuba).
- **Initialism**: pronounced letter by letter (CIA, FYI, PR).
- **Shortened word**: part of a word or phrase, sometimes with a period (Dr., etc., min, CA).

### Long and short forms

*App*, *demo*, and *sync* are short versions of words, not abbreviations, and take no period. If
you're unsure, use the speaking test: if you say the short version as a word, treat it as a word.

### When to use

- Use standard acronyms that save the reader time.
- Spell out abbreviations on first reference.
- Don't abbreviate terms that aren't related to the document's main topic.
  - Recommended: The internet of things (IoT) service can connect to sensors in low Earth orbit.
  - Not recommended: The IoT (internet of things) service can connect to sensors in LEO (low Earth
    orbit).
- Be wary of specialized abbreviations your readers may not know.

### When to spell out

Spell out on first mention with the abbreviation in parentheses: *Border Gateway Protocol* (*BGP*).
Use the abbreviation alone thereafter. If you use it only once, include it only if it's as commonly
used as the spelled-out term.

If the first mention is in a heading, you can use the abbreviation there and spell it out in the
first paragraph that follows.

Consider the audience. Spelling out helps translation and non-native readers. Skip it if your
audience will certainly recognize the term (you needn't expand *API* for developers). And skip it
when expansion doesn't help: *portable document format* doesn't clarify *PDF*.

Rarely need spelling out: AI, API, DVD, file formats (PDF, XML), HTML, PC, RAM, REST, units of
measurement (MB, MiB, GB, GiB), URL, USB.

### Formatting introductions

- Italicize both the spelled-out term and the abbreviation.
  - Recommended: Establish *Border Gateway Protocol* (*BGP*) sessions…
  - Not recommended: Establish *Border Gateway Protocol* (BGP) sessions…
- Capitalize the spelled-out form only if it's a proper noun or conventionally capitalized. Don't
  capitalize just because the abbreviation is uppercase.
  - Recommended: data manipulation language (DML)
  - Not recommended: Data Manipulation Language (DML)
- Include the abbreviation inside the link text.

### Abbreviations not to use

- Don't use *i.e.* or *e.g.*; use *that is* and *for example*.
- *etc.* is occasionally acceptable but usually better rephrased.
- No internet slang: *tl;dr*, *ymmv*, *RTFM*.
- Prefer the common full word: *approximately*, not *approx.*
- Spell out symbol substitutions: *10 times faster*, not *10x faster*.

### Periods

- No periods with acronyms or initialisms.
- Period at the end of a shortened word, except date and time abbreviations.
- No period after a shortened form you say as a word (*app*, *sync*).
- No period in country, US state, or District of Columbia (DC) abbreviations.

### Other

- Don't use abbreviations as verbs. Recommended: *Use SSH to log in to your remote shell.* Not
  recommended: *Then ssh into your remote shell.*
- *a* or *an* depends on pronunciation: *a* before a consonant sound, *an* before a vowel sound.
  Base the choice on the pronunciation most common for your audience.

---

## 10. Punctuation

### Commas

**Serial commas.** In a series of three or more items, use a comma before the final *and* or *or*.

- Recommended: Locations are divided into zones, regions, and multi-regions.

**After introductory words and phrases.** Generally, yes.

- Finally, only groups that contain parameters appear in this list.
- Based on the requirements of your game, you can implement this method.

**Between two independent clauses** joined by a coordinating conjunction (*and*, *but*, *or*,
*nor*, *for*, *so*, *yet*), insert a comma before the conjunction, unless both clauses are very
short.

| Recommended | Not recommended |
|---|---|
| The libraries make feed creation easier, and they ensure that only valid feeds are produced. | …easier and they ensure… |
| Type your ID and click **OK**. | Type your ID, and click **OK**. |

**Independent plus dependent clause.** Insert a comma only if the sentence could otherwise be
misread.

| Recommended | Not recommended |
|---|---|
| Direct-access flags are plain variables and can be read directly. | …plain variables, and can be read directly. |
| The manager acknowledged the last team member who entered the room, and started the meeting. | …who entered the room and started the meeting. |

**Other clauses.**

- Put a comma before *which* at the start of a nonrestrictive clause.
- Put a semicolon, period, or dash before a conjunctive adverb (*otherwise*, *however*,
  *therefore*), and a comma after it.
- Don't put a comma before causal *because* unless it starts a nonrestrictive clause.

| Recommended | Not recommended |
|---|---|
| Name of the group, which has a maximum length of 200 characters. | Name of the group which has a maximum length of 200 characters. |
| The variable must have a value; otherwise, the server returns an error. | The variable must have a value otherwise the server returns an error. |
| You can use the same key name in multiple backend services, because each set of keys is independent. | …multiple backend services because each set of keys is independent. |

### Quotation marks

Use American English conventions when punctuating quotations. Put titles of shorter works
(articles, episodes) in quotation marks, unless they're part of a link. Put quotation marks and
end punctuation outside link text.

### Ampersands

Don't use *&* as a conjunction or shorthand for *and*, including in headings and navigation.
Exception: referring to a UI element or menu name that itself uses *&*, and technical use in code.

---

## 11. Text formatting

**Bold.** Use `<b>` or `**` only for UI elements and run-in headings, including at the start of
notices. In Markdown, prefer `**` over `__`; the double underscore is hard to distinguish in an
editor.

**Italic.** Use sparingly, via `<i>` or `_`. Use it when discussing or introducing terms, defining
terms, or using words as words. For emphasis, use italics rather than bold or underline, though
usually the wording should carry the emphasis on its own. In HTML, use `em` for semantic emphasis;
Markdown has no semantic tagging, so use underscores. Prefer `_` over `*` so italics stay visually
distinct from bold in source.

Italicize titles of books, movies, web series, and other full-length works, unless they're part of
a link. Italicize mathematical variables (*x* + *y* = 3) but not operators. Italicize version
variables: version 1.4.*x*.

**Underline.** Reserve for link text.

**Code font.** Use `<code>` or backticks for code in text, inline code, and user input. Use
`<pre>` or fenced blocks for code samples. Never override or modify font styles inline.

**Capitalization.** American English rules; sentence case in all headings, titles, and navigation;
all-capitals for placeholders.

**Font type, size, colour.** Don't override global styles. Use semantic HTML or Markdown to
control text style rather than manually applying a monospace font.

---

## 12. Headings and titles

Use sentence case. Use descriptive, unique headings: they help readers navigate both the page and
their browser history.

### Wording

| Guidance | Recommended | Not recommended |
|---|---|---|
| Task-based heading: start with a bare infinitive (base-form verb). Common in quickstarts, how-tos, tutorials. | Create an instance | Creating an instance |
| Conceptual heading: use a noun phrase that doesn't start with an *-ing* verb. | Migration to the cloud | Migrating to the cloud |
| Section not required for all users: prefix with *Optional:* | Optional: Customize your alias | Customize your alias (optional) |

Write the document title based on the document's primary purpose. If a tutorial has a conceptual
introduction, the title is still task-based.

Use one level-1 heading per page, and only once. Avoid repeating the exact page title in a heading
on the page.

Mixing task-based and conceptual heading styles in one document is fine; use whichever fits each
section.

### *-ing* forms

Avoid *-ing* verb forms as the first word of a heading. They translate inconsistently and increase
character count. Exceptions where no alternative exists (*Billing*, *Pricing*) are fine. *-ing*
forms later in a heading are fine: *Introduction to BigQuery monitoring*.

### Format

- Sentence case throughout.
- Keep punctuation simple. Complex punctuation usually signals a heading that needs rewriting.
- Limit abbreviations. Use one only if it's the more commonly known form, and define it in the
  first paragraph after the heading.
- Don't number headings to indicate sequence; rely on hierarchy and order.
- Avoid code items in headings. If you must, add a descriptive noun to the code-font item.
- Don't put links in headings; they read as styling.

### Hierarchy

- Don't use heading tags for visual formatting. Use CSS.
- Structure content with real heading tags (`h1`/`h2`/`h3`, or `#`/`##`/`###`).
- Don't skip levels: an `h3` goes only under an `h2`.
- Don't leave a heading empty. Follow every heading with content.

### Referring to a group of sections

When introducing a group of subsections, use *the following sections*. Don't use *this section* or
*these sections*; both are ambiguous.

---

## 13. Lists

### List or table

Both present sets of similarly structured items. Tables suit structured data with multiple
properties per item; lists suit sequences or a simple collection.

Don't use a list for a single item. If you want to set one item off from surrounding text, use
some other formatting.

### Types

| Type | Use for | HTML |
|---|---|---|
| Numbered | Items where sequence matters: ordered steps, phases, priorities. Nested sequential lists use lowercase letters, then lowercase Roman numerals. | `ol`, `li` |
| Bulleted | Items where sequence doesn't matter. Make clear whether every item is required. | `ul`, `li` |
| Description | Terms each with a description or definition, such as a glossary. | `dl`, `dt`, `dd` |
| Description with bulleted run-in headings | Introductory terms each followed by an explanation, when you want to highlight several concepts or save space. | `ul`, `li` |

### Multiple paragraphs

Any list item can contain more than one paragraph. Use `p` elements, not `br`.

### Introductions

Introduce a list with the appropriate context, usually an introductory sentence. End it with a
colon if it immediately precedes the list, or a period if there's intervening material such as a
note.

If the heading immediately before the list is sufficient context, you can skip the introduction.

Introduce with a complete sentence, not a fragment completed by the list items. *The following*
works well as a noun phrase.

| Recommended | Not recommended |
|---|---|
| Use the **Submit** button for any of the following purposes: | Use the **Submit** button to: |
| To get the USB driver, follow these steps: | To get the USB driver: |
| If you need to add an instance manually, do the following: | If you need to add an instance manually: |

### Parallel syntax

Use the same structure for every item in a list.

### Capitalization and end punctuation

**Numbered, lettered, and bulleted lists.** Start each item with a capital letter, unless case
carries meaning (a list of glossary terms, for example). End each item with a period or other
sentence-ending punctuation, except when:

- The item is a single word.
- The item has no verb.
- The item is entirely in code font.
- The item is entirely link text or a document title.

If punctuation ends up inconsistent, either rewrite for parallel construction or punctuate every
item.

Examples:

> The following words are adjectives:
> - Big
> - Small
> - Gratuitous

> You can do any of the following by using the API:
> - Create an item.
> - Replace one item with another.
> - Update an item.

**Description lists.** Don't add an explanatory phrase to only one item in a bulleted list; use a
description list and explain all of them. Capitalize each term; don't end the term with a period;
generally end each description with a period.

**Run-in headings.** Start with a capital. End with a period or a colon, consistently within the
list. Whether the punctuation is bolded is a judgement call based on on-page consistency. After a
period, start the description with a capital and end it with a period. After a colon, start
lowercase; end with a period only if the description contains a verb or expresses a standalone
thought, and without one if it's a list of items or short verbless phrases.

Don't use a dash to set off a description from its term.

> - **Big**: a short word
> - **Relevant**: a fancy word
>
> - **Coffee**: latte, mocha, cappuccino, espresso
> - **Tea**: chai, black tea, green tea, herbal tea
>
> - **It increases fuel economy by reducing baggage weight**. By charging astronomical prices…
> - **It carries more passengers per flight**. By reducing leg room…

### Comma-separated lists in a paragraph

Use serial commas. Avoid ending with *etc.* or *and so on*. Instead, introduce the list so it's
clear it isn't exhaustive.

- Recommended: The service processes data like event logs, clickstream data, social network
  interactions, and e-commerce transactions.
- Not recommended: The service processes event logs, clickstream data, social network
  interactions, e-commerce transactions, etc.

---

## 14. Procedures

A procedure is a sequence of numbered steps for accomplishing a task.

### Introductions

Usually introduce a procedure with a sentence that adds context the heading doesn't already
provide. If the heading says everything, skip the introduction. Use a colon if the sentence
immediately precedes the steps, a period if something intervenes.

An imperative introduction is fine. A sentence fragment completed by the steps is not.

- Recommended: To customize the buttons, follow these steps:
- Also recommended: Customize the buttons:
- Also recommended: To customize the buttons, do the following:
- Not recommended: To customize the buttons:

### Single-step procedures

Write it as one sentence formatted as a bulleted list item, not a one-item numbered list.

- Recommended: To clear (flush) the entire log, click **Clear logcat**.

### Sub-steps

Sub-steps use lowercase letters; sub-sub-steps use lowercase Roman numerals. Treat a step with
sub-steps like an introductory sentence, ending with a colon or period as appropriate.

### Order of components within a step

1. Describe the action.
2. Give the command, if any.
3. Explain any placeholders in the command.
4. Explain the command further, if necessary.
5. Show the output, if necessary.
6. In a separate paragraph, explain the result of the action.

### Multi-action steps

One action per step, generally. You can combine small actions using angle brackets for sequential
menu selections: *Click **Next > Finish***. If a step feels too long, split it.

### Multiple procedures for the same task

Prefer documenting one procedure that's accessible to all readers. If all methods are accessible,
pick the shortest and simplest. If you must document several, separate them into different pages,
headings, or tabs. Choose a procedure that:

- Can be completed with a keyboard alone.
- Is shortest.
- Uses a language most of your audience knows.

### Repetition

Don't repeat procedures; reference and link to them.

### Optional steps

Begin the step with *Optional* followed by a colon.

- Recommended: Optional: Type an arbitrary string…
- Not recommended: (Optional) Type an arbitrary string…

### Location before action

Tell the reader where before you tell them what.

- Recommended: In Google Docs, click **File > New > Document**.
- Not recommended: Click **File > New > Document** in Google Docs.

If procedures are split across headings, restate the location in each one.

### Goals

State the goal before the action.

- Recommended: To start a new document, click **File > New > Document**.
- Not recommended: Click **File > New > Document** to start a new document.

If the "To…" format could make a required step look optional, use the colon format instead:
*Start a new document: click **File > New > Document***. Judge this by how the step's goal relates
to the procedure's goal. "To create the chart" is obviously required; "To sort the data by date"
might not be, so use "Sort the data by date:".

### Results and justifications

State the action first, the result second, in the same paragraph. Watch out for repetitive bolding
of UI elements.

- Recommended: Click **Run**. The query results appear after the query runs.
- Recommended: 1. Click **Enter**. 2. In the **New file** dialog that appears, click **Next**.
- Not recommended: 1. Click **Enter**. The **New file** dialog appears. 2. In the **New file**
  dialog, click **Next**.

Where a justification helps, state the action first: *Store the private key in a secure location.
You need it later.*

### Summary

| Guidance | Recommended | Not recommended |
|---|---|---|
| Start each step with an imperative verb. | Clone the repository that contains the sample data. | You need the project ID later. Retrieve the project ID. |
| Use complete sentences. | | |
| Use parallel structure and consistent verb form. | Download the service account key. Click **More**, and then click **Download**. | Download the service account key by clicking **More** and then clicking **Download** file. |
| Prefix optional steps with *Optional:* | Optional: Type an arbitrary string… | (Optional) Type an arbitrary string… |
| Set the context (tool, environment). Restate it in each procedure. | In Cloud Shell, connect to the development cluster. | |
| State location before action. | In Google Docs, click **File > New > Document**. | Click **File > New > Document** in Google Docs. |
| State purpose before action. | To start a new document, click **File > New**. | Click **File > New** to start a new document. |
| No directional language. Provide a screenshot if an element is hard to find. | In the preceding diagram… | In the diagram below… |
| Don't use *please*. | To open a document, click **File > Open**. | To open a document, please click **File > Open**. |
| Avoid *run the following command*. Say what the command does. | In Cloud Shell, deploy the load generator: | Run the following command: |
| If the reader must press Enter, include it in the step. | Click the search box, type `custom function`, and then press **Enter**. | Click the search box and type `custom function`. Press **Enter**. |
| Don't include keyboard shortcuts. | Copy the command, and then paste it… | Press Ctrl+C, and then press Ctrl+V… |
| Where there's more than one way, give only the best way. | | |
| Give the reader prerequisites in advance. Having information ahead of time supports task management, memory, and emotional regulation. | The following hardware and software are required: | |
| Use as few steps as possible; limit interruptions. | | |
| One reader decision at a time; one instruction per list item. | | |

---

## 15. Links and cross-references

Cross-references generally link to non-essential information that adds to understanding. Used
well they help readers navigate; used carelessly they're disruptive.

### Choose links selectively

Every link is a decision for the reader and a chance for them to lose their place.

**Provide context on the page.** Where possible, define a term, explain a concept briefly, or give
a couple of steps inline rather than linking away. For another product's standards, linking to
good external documentation beats trying to reproduce it, but if a few sentences is all your
reader needs, save them the trip.

**Avoid duplicate links** to the same destination on one page. Exceptions: linking to a specific
section, very long pages where the links are far apart, and pages with multiple entry points (a
procedure section and a troubleshooting section might each need the link).

**Link to the most relevant page, and the most relevant heading on that page.** Avoid multiple
links doing the same job.

### Descriptive link text

Use short, unique, descriptive phrases that give context. Screen reader users often jump link to
link without the surrounding words; sighted readers scan for links. Sometimes you have to rework a
sentence to produce good link text.

Two workable options:

**Page title as link text.** Match the link text to the page title or heading you're referencing.

**Descriptive phrase as link text.** Describe the destination, capitalized as part of the
sentence. Put important words first, keep it short, and don't reuse the same link text for
different targets in one document.

- Recommended: You can use Cloud Scheduler and Cloud Functions to manage
  [task scheduling on Compute Engine](…).
- Not recommended: See [this blog post](…).

**Avoid vague link text.** Never *this document*, *this article*, or *click here*.

**Avoid URLs as link text.** Use the page title or a description instead. (Exception: some legal
documents.)

**Include abbreviations in link text.**

- Recommended: [Google Kubernetes Engine (GKE)](…)
- Not recommended: [Google Kubernetes Engine](…) (GKE)

**Link to commands** with the description of the code element inside the link text, unless that's
awkward or redundant.

- Recommended: …run the `gcloud instances create` command with the [`--hostname` flag](…).
- Not recommended: …with the [`--hostname`](…) flag.
- Recommended: This service supports the [`GET`](…), [`HEAD`](…), and [`OPTIONS`](…) methods.
- Not recommended: …supports the [`GET` method](…), [`HEAD` method](…)…

### Link introductions

When a cross-reference gets its own sentence, use consistent phrasing: "For more information,
see…" or "For more information about…, see…". Include the "about" clause when the link text and
surrounding context don't make the reason obvious. Don't use *on* instead of *about*. Use *see*.

- Recommended: For more information about task scheduling, see [Reliable task scheduling…](…).
- Not recommended: For more information on indexes, see [Manage indexes](…).

### Clarify the purpose of a link

Make it clear why you're sending the reader there, specifically, without repeating the link text.

### Explain unexpected behaviour

- **Downloads and mailto links**: say so in the link text, and mention the file type.
- **Links to sections on the same page**: use a standard phrase such as "see the
  [X](#x) section of this document."
- **Links to sections on another page**: use normal cross-reference wording. If the section title
  is identical to one on the source page, add context.
- **Links that open in a new tab**: say so.
- **Links to another domain**: see below.

### Open links in the current tab

Don't force new tabs or windows. If a link genuinely must, tell the reader in the link text:
`<a href="…" target="_blank">Accessible content (opens in a new tab)</a>`.

### No external link icons

Don't use an icon to indicate an off-site link. If it matters that the reader is leaving, say so
in the text.

### Punctuation, quotation marks, italics

Put punctuation immediately before or after a link outside the link tags.

Don't put linked cross-reference text in quotation marks. For an unlinked reference to a document
section, short work, or part of a series, use quotation marks. For an unlinked reference to a
full-length work, use italics.

### Navigation

Avoid linking outside the documentation set from the table of contents. Put the link in a page
instead. If you must, make it clear the reader is leaving.

### Styling link text

- Contrast link text colour against body text colour.
- Underline link text, and don't underline non-link text.
- Make visited links change colour, using colour-blind-friendly changes.

---

## 16. Code in text

In ordinary sentences (as opposed to code samples), use code font for most things related to code.
Code font signals text to be entered verbatim, shows where the boundaries of that text are, and
separates the entity from surrounding prose. Use `code` in HTML, backticks in Markdown.

### Put in code font

Attribute names and values; class names; command output; command-line utility names (`gcloud`,
`kubectl`, `bq`); data types; database elements such as row and column names; defined constant
values; DNS record types; HTML and XML element names (without angle brackets); enum names;
environment variable names; filenames, extensions, and paths; folders and directories; HTTP
content-type values; HTTP status codes; HTTP verbs; IAM role names; IP addresses; language
keywords; method and function names; namespace aliases; placeholder variables; package names; port
numbers; query parameter names and values; strings such as URLs or domain names used in commands
and code; text the user types; UI elements rendered from previously entered text.

Don't put quotation marks around code unless the quotation marks are part of the code.

### Keep in ordinary font

- Domain names.
- Names of products, services, and organizations.
- URLs the reader is meant to follow in a browser. (Usually better formatted as a link with
  descriptive link text.)

### Code in UI elements

If a UI element also meets the requirements for code font, use both code font and bold: *In the
**Network** list, select **`my-net-2`***.

### Sometimes code font

- **Boolean values.** A literal value is code (`true`, `false`, `1`, `0`). The evaluation of a
  condition described in prose is not: "If true, validates the SSL certificate."
- **Command-line utility names.** Code font for the command, ordinary font for the project or
  product: "Invoke the GCC 8.3 compiler using `gcc`." "The options for the `curl` command are
  explained on the curl project website."
- **Email addresses.** Code font when it's computer input or output; ordinary font and hyperlinked
  when it's a way to contact someone.

### Method names

Omit the class name unless including it prevents ambiguity.

- Recommended: To retrieve the zebra's metadata, call its `get` method.
- Not recommended: …call its `animal.get` method.

### HTTP status codes

Use *status code*, not *response code* or *error code*. Put number and name in code font: "an HTTP
`400 Bad Request` status code". For a range, use N*xx*: "an HTTP `2xx` or `400` status code". Or
specify exactly: "an HTTP status code in the `200`-`299` range".

### Grammatical treatment of code elements

Don't use code elements as English verbs or nouns, and don't inflect them for plural or
possessive. Add a noun after the code element and inflect that.

| Recommended | Not recommended |
|---|---|
| The `ADDRESS` constant's value is defined in the `settings.h` file. | `ADDRESS`'s value is defined in `settings.h`. |
| To add the data, send a `POST` request. | `POST` the data. |
| You can't call the `close` method for a file before you call `open`. | `Close`ing the file requires you to have `open`ed it first. |
| Takes an array of `INT64` values and returns `BYTES` values. | Takes an array of extended ASCII code points (ARRAY of INT64) and returns BYTES. |

---

## 17. UI elements and interaction

### Focus on the task

Where practical, describe what the reader should accomplish rather than the widgets and gestures.
This helps the reader understand the purpose and future-proofs the procedure.

- Recommended: Refresh the page. / Expand the **Advanced options** section.

But know the audience. Sometimes the point of a procedure is to walk the reader through the page,
or the UI isn't obvious. Then be explicit: *Click **Refresh***.

### Formatting names

Put UI element names in bold (`b` in HTML, `**` in Markdown): buttons, menus, dialogs, windows,
list items, anything with a visible name. Don't use code font for UI elements unless the element
also meets the requirements for code font, in which case use both.

Don't bold official feature or product names, except where the name directly refers to an element
on the page.

- Recommended: In the **New project** window, select the **New activity** checkbox, and then click
  **Next**.
- Not recommended: In the New Project window, select "New Activity", and then click the "Next"
  button.

Provide context when documenting an element outside a procedure: "…in the **Current jobs** section
of the service console," not just "…in the **Current jobs** section."

### Capitalization

Follow the label as it appears. If labels are inconsistent or all uppercase, use sentence case.

| Guidance | Recommended | Not recommended |
|---|---|---|
| All-uppercase label | Click **Refresh**. | Click **REFRESH**. |
| Inconsistently cased labels | Click **New project**, and then click **New activity**. | Click **NEW PROJECT**, and then click **New Activity**. |

### Referring to elements

Don't use UI element names as verbs or nouns.

| Recommended | Not recommended |
|---|---|
| In the **Name** field, enter an account name. | **Name** the account. |
| To save the settings, click **Save**. | **Save** the settings. |
| In the **Service account ID** field, enter a name. | Specify a **Service account ID**. |

### Terminology

Focus on the feature and its functionality, not the widget type. Both of these work: *Go to
**File > Tools*** and *In the **File** menu, click **Tools***.

No slang for UI elements (*hamburger icon*, *zippy*).

- **Window**: the whole application window, or a modular element you can open and close.
- **Page**: preferred for a web page and for a subpage of a console.
- **Dialog**: a smaller window detached from and in front of the main window. Not *pop-up window*.
- **Pane** or **panel**: a distinct rectangular region within a larger window, usually coupled to
  surrounding regions. Don't call it a window, section, area, or column.
- **Section**: a labelled grouping of options and controls within a window, pane, or panel. Don't
  call it an area or column.
- **Menu bar / menu / command**: use *command* for an item in a menu, not *choice*, *menu item*,
  or *option*. (Exception: documenting how to build an interface.) Use *the **X** menu*. Don't use
  *drop-down* as a synonym for *menu*.
- **Navigation menu**: not *navigation bar*, *pane*, *panel*, or *window*.
- **Toolbar**: a set of buttons for common actions. A toolbar button with a menu is a *menu
  button*.
- **Tab**: use *the **X** tab*.
- **Text box**: use *box* and *the **X** box*. Format typed text in code font. In Google Cloud and
  Workspace docs, use *field*.
- **List box**: *the **X** list* or *the **X** box*, whichever is clearer.
- **Combo box**: *the **X** box*; use *type or select* or *enter*.
- **Spin box**: *the **X** box*; use *enter*.
- **Checkbox**: *the **X** checkbox*. Prefer *select* and *clear* over *check* and *uncheck*. For
  state, use *selected* / *not selected*.
- **Radio button**: use the button's label, or refer to the group by its label.
- **Expander arrow**: use *expander arrow* and *expandable section*, not *expando* or *zippy*.
- **Toggle**: never use *toggle* as a verb. Describe the action: "To turn on the setting, click
  the **Wi-Fi** toggle." If you don't know the starting state, name the target position.

### Angle brackets

An alternative to "In the **File** menu, select **Open**":

- Put a nonbreaking space (`&nbsp;`) before each angle bracket.
- Wrap the whole sequence in a single bold tag, not each name separately.
- Wrap the bracket in a span with `aria-label="and then"`, or some screen readers say "greater
  than."

Use this only for menu items. Don't chain different kinds of UI element together.

- Recommended: Select **MyApp > Preferences**, and then select the **Languages** preference pane.
- Not recommended: Select **MyApp** > **Preferences** > **Languages** > **+** > **CSS**.

### Buttons and icons

Refer to a button by its label: *Click **OK***, not *Click the "OK" button*.

For a button with an icon, use the name from the tooltip and put the icon before the name, with a
nonbreaking space if needed. Not just the icon alone. If the tooltip matches the icon name, use an
empty `alt` attribute.

If you don't know an icon's name, inspect the element and look for `aria-labelledby`, `aria-label`,
`aria-describedby`, `label`, `placeholder`, or `title`. If a button has no tooltip, file a bug;
tooltips matter for accessibility and discoverability.

If a UI element name ends with an ellipsis, drop the ellipsis: *Click **Browse***.

No directional language. For hard-to-find elements: use the icon plus the tooltip name, add
context ("On the Cloud Run toolbar…"), or use a screenshot.

### Keyboard keys

Use `kbd` for keys and combinations; in non-HTML markup, use monospace.

- Use uppercase for letter keys: `Control+S`, not `Control+s`.
- Use `code`, not `kbd`, when the key's value is being entered as text input.
- Refer to a key by name; if ambiguous, *the `Esc` key*.
- Spell out modifier keys (Command, Control, Option, Shift). No symbols.
- Combination form: *`MODIFIER+KEY_NAME`*; with Shift, *`MODIFIER+Shift+KEY_NAME`*.
- For multiple operating systems, put the macOS shortcut in parentheses after the Windows and
  Linux one: "press `Control+C` (or `Command+C` on macOS)". Not "`Ctrl+C` (`⌘+C`)".
- Spell out confusable characters: comma, hyphen, period, plus.
- Use *keyboard shortcut* or *key combination*.
- Use *press* for causing an action; *enter* or *type* for entering text.

### Prepositions

| Preposition | Elements |
|---|---|
| in | dialogs, fields, lists, menus, panes, windows |
| on | pages, tabs, toolbars |

### Verbs in procedures

Click, choose, drag, enable, enter, type, go to, hold the pointer over, press, select, tap, turn
on, turn off.
