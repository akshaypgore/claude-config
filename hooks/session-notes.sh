#!/usr/bin/env bash
# Stop hook: append the latest user prompt and Claude's reply to a per-session notes file.
# Makes no model call, so it costs no tokens.
# Output: ~/.claude/session-notes/<session-id>.md
set -uo pipefail

input=$(cat)
session_id=$(jq -r '.session_id // "unknown"' <<<"$input")
transcript=$(jq -r '.transcript_path // ""' <<<"$input")
cwd=$(jq -r '.cwd // ""' <<<"$input")

[[ -f $transcript ]] || exit 0

dir="$HOME/.claude/session-notes"
mkdir -p "$dir"
out="$dir/$session_id.md"

# Last user message that has text (skips tool-result entries).
last_user=$(jq -rs '
  [.[] | select(.type == "user") | .message.content
    | if type == "string" then . else ((. // []) | map(select(.type == "text") | .text) | join("\n")) end
    | select(. != null and . != "")] | last // ""' "$transcript")

# Current turn's reply. Newer Claude Code sends it in the hook input; the
# transcript can still hold the previous turn's reply when the hook runs.
# Fall back to the transcript only if the field is missing.
if [[ $(jq -r 'has("last_assistant_message")' <<<"$input") == true ]]; then
  last_assistant=$(jq -r '.last_assistant_message // ""' <<<"$input")
else
  last_assistant=$(jq -rs '
    [.[] | select(.type == "assistant")
      | ((.message.content // []) | map(select(.type == "text") | .text) | join("\n"))] | last // ""' "$transcript")
fi

# Keep each entry bounded.
last_user=${last_user:0:8000}
last_assistant=${last_assistant:0:8000}

if [[ ! -f $out ]]; then
  printf '# Session %s\n' "$session_id" >"$out"
fi

{
  printf '\n## %s\n\n' "$(date '+%Y-%m-%d %H:%M:%S')"
  printf -- '- cwd: %s\n\n' "$cwd"
  printf '**User:**\n\n%s\n\n' "$last_user"
  printf '**Claude:**\n\n%s\n' "$last_assistant"
} >>"$out"

# Delete other sessions' notes that have been idle for 24 hours (1440 minutes).
# Active sessions write on every turn, so their files stay fresh and are kept.
find "$dir" -maxdepth 1 -type f -name '*.md' ! -name "$session_id.md" -mmin +1440 -delete

exit 0
