#!/usr/bin/env bash
# Set up the Claude Code plugins of this repo on a computer, or update them.
#
# Usage: scripts/setup.sh [--dry-run]
#
# Each run is safe to repeat. It reads scripts/plugins.txt, and it changes only
# the Claude Code plugin settings of the user. macOS has bash 3.2, so this file
# uses no associative arrays.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIST="$HERE/plugins.txt"
OWN_MARKET="andymai"
OWN_REPO="andymai/skills"

DRY_RUN=""
case "${1:-}" in
  "") ;;
  --dry-run) DRY_RUN=1 ;;
  *) echo "usage: $0 [--dry-run]" >&2; exit 2 ;;
esac

if [ -z "$DRY_RUN" ] && ! command -v claude >/dev/null 2>&1; then
  echo "Claude Code is not installed. See https://code.claude.com/docs/en/overview" >&2
  exit 1
fi

run() {
  echo "+ $*"
  [ -n "$DRY_RUN" ] || "$@" </dev/null
}

failed=""
added=" "
add_market() { # <name> <owner/repo>
  case "$added" in *" $1 "*) return 0 ;; esac
  run claude plugin marketplace add "$2" && run claude plugin marketplace update "$1" || return 1
  # Only a marketplace that is ready goes in the list, so the next plugin tries a failed one again.
  added="$added$1 "
}

while read -r plugin repo _ || [ -n "${plugin:-}" ]; do
  case "${plugin:-}" in "" | \#*) continue ;; esac
  market="${plugin##*@}"
  if [ "$market" = "$OWN_MARKET" ]; then repo="$OWN_REPO"; fi
  if [ -n "${repo:-}" ] && ! add_market "$market" "$repo"; then
    failed="$failed $plugin"
    continue
  fi
  # An install of a plugin that is there already does not update it.
  if ! run claude plugin install "$plugin" || ! run claude plugin update "$plugin"; then
    failed="$failed $plugin"
  fi
done <"$LIST"

missing=""
for program in git gh jq python3; do
  command -v "$program" >/dev/null 2>&1 || missing="$missing $program"
done
[ -z "$missing" ] || echo "Not found (some skills use these):$missing"

if [ -n "$failed" ]; then
  echo "Not installed:$failed" >&2
  exit 1
fi
if [ -n "$DRY_RUN" ]; then
  echo "Dry run: nothing changed."
  exit 0
fi
echo "Done. Start a new Claude Code session, or run /reload-plugins."
