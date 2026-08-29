#!/usr/bin/env bash
# Extract the durable, documentable facts from a Rails app into a single Markdown
# file the docs repo can keep and diff.
#
#   ./extract-rails-facts.sh /path/to/rails/app > .claude/product-facts.md
#
# The point is not to mirror the codebase — it is to capture the handful of things
# documentation makes claims about and that silently drift: URLs, status
# vocabularies, the object model, and user-facing wording. Commit the result, and a
# later re-run diffs against it to show what changed under the docs.
#
# Everything here is read-only. `rails routes` boots the app; if that isn't
# available the script falls back to parsing config/routes.rb and says so.

set -uo pipefail

APP="${1:?usage: extract-rails-facts.sh /path/to/rails/app}"
[ -f "$APP/config/routes.rb" ] || { echo "Not a Rails app: $APP" >&2; exit 1; }

echo "# Product facts"
echo
echo "Extracted from \`$APP\` on $(date +%Y-%m-%d)."
echo "Regenerate with the skill's \`scripts/extract-rails-facts.sh\`. Do not hand-edit."
echo

# --- Reader-facing URLs -------------------------------------------------------
# Only GET routes a person can navigate to. API, framework, and job-runner mounts
# are dropped: nothing in end-user docs should link to them.
echo "## Reader-facing URLs"
echo
echo "Verify every internal link and every documented path against this list."
echo
if ROUTES=$(cd "$APP" && bin/rails routes 2>/dev/null) && [ -n "$ROUTES" ]; then
	ALL=$(printf '%s\n' "$ROUTES" \
		| awk '$2 == "GET" { print $3 }' \
		| sed 's/(\.:format)//' \
		| grep -vE '^/(api|rails|cable|sidekiq|letter_opener|assets|up)(/|$)' \
		| grep -vE '^\s*$' \
		| sort -u)
	STATIC=$(printf '%s\n' "$ALL" | grep -v ':' | grep -v '\*')
	DYNAMIC=$(printf '%s\n' "$ALL" | grep -E ':|\*')

	echo "Fixed paths — these are what documentation should link to:"
	echo
	echo '```'
	printf '%s\n' "$STATIC"
	echo '```'
	echo
	echo "Parameterised paths ($(printf '%s\n' "$DYNAMIC" | grep -c . ) of them) take a record id and"
	echo "are not linkable from docs. Their shapes:"
	echo
	echo '```'
	printf '%s\n' "$DYNAMIC" | sed -E 's#/:[a-z_]+#/:id#g' | sort -u | head -60
	echo '```'
	echo
	echo "_$(printf '%s\n' "$STATIC" | grep -c .) fixed, $(printf '%s\n' "$DYNAMIC" | grep -c .) parameterised._"
else
	echo "> \`bin/rails routes\` did not run, so this is parsed from \`config/routes.rb\`"
	echo "> and is less reliable — nested and drawn routes may be missing."
	echo
	echo '```'
	grep -oE "^\s*(get|resources?|root)\s+[:'\"][a-z0-9_/\"']+" "$APP/config/routes.rb" \
		| sed 's/^[[:space:]]*//' | sort -u
	echo '```'
fi
echo

# --- Status vocabularies ------------------------------------------------------
# Rails enums are the product's real state names. Docs that invent a status, or
# capitalise one differently from the app, send readers looking for something
# that isn't on screen.
echo "## Status vocabularies (enums)"
echo
echo "These are the exact state names. Never document a status that isn't here."
echo
for f in "$APP"/app/models/*.rb; do
	[ -f "$f" ] || continue
	# An enum body may span lines; take from `enum` to the closing brace/bracket.
	block=$(awk '/^[[:space:]]*enum[[:space:]]/{c=1} c{print} /}|\]/{if(c && !/^[[:space:]]*enum[[:space:]]*:?[a-z_]+,?[[:space:]]*$/) c=0}' "$f" 2>/dev/null)
	[ -n "$block" ] || continue
	echo "**$(basename "$f" .rb)**"
	echo
	echo '```ruby'
	printf '%s\n' "$block" | sed 's/^[[:space:]]*//' | grep -vE '^$'
	echo '```'
	echo
done

# --- Object model -------------------------------------------------------------
echo "## Object model"
echo
echo "Every model, as the app names it. Documentation terminology should trace back"
echo "to one of these — where it doesn't, that is a deliberate reader-facing rename"
echo "and belongs in the profile's vocabulary table."
echo
echo '```'
ls "$APP"/app/models/*.rb 2>/dev/null \
	| xargs -n1 basename 2>/dev/null \
	| sed 's/\.rb$//' \
	| grep -vE '^(application_record|current)$' \
	| sort
echo '```'
echo

# --- User-facing wording ------------------------------------------------------
# The i18n file is the closest thing to a canonical list of what the UI actually
# says. Grepping it beats guessing a button's label.
echo "## User-facing strings"
echo
LOCALE="$APP/config/locales/en.yml"
if [ -f "$LOCALE" ]; then
	echo "Source: \`config/locales/en.yml\` ($(grep -cvE '^\s*#|^\s*$' "$LOCALE") non-comment lines)."
	echo "Grep it for a label before writing one:"
	echo
	echo '```bash'
	echo "grep -rn 'import' $LOCALE"
	echo "grep -rn --include='*.erb' -i 'Import source' $APP/app/views"
	echo '```'
	echo
	echo "Top-level keys:"
	echo
	echo '```'
	grep -E '^  [a-z_]+:' "$LOCALE" | sed 's/:.*//;s/^  //' | sort -u | head -40
	echo '```'
else
	echo "No \`config/locales/en.yml\` — read \`app/views\` for labels instead."
fi
echo

echo "## What this file cannot tell you"
echo
echo "Routes prove a URL exists, not that a reader can reach it or is allowed to."
echo "Enums prove a state exists, not what moves a record between states."
echo "Models prove a thing exists, not what it means to a customer."
echo "Confirm behaviour with the person who built it, or by using the app."
