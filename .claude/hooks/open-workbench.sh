#!/usr/bin/env bash
# Claude Code SessionStart hook: open this instrument's page in daisy-workbench.
# Finds the workbench, then runs its scripts/open-workbench.sh, which starts serve.py if needed
# and opens the browser (the Windows one under WSL). Never blocks or fails the session.
#
# Settings (environment, e.g. in ~/.bashrc):
#   DAISY_WORKBENCH_DIR=/path/to/daisy-workbench   if it isn't next to this repo or in ~/audio_experiments
#   DAISY_WORKBENCH_AUTOOPEN=0                     to turn the automatic opening off
# Run it by hand with --force to open even when DAISY_WORKBENCH_AUTOOPEN=0 (the /workbench skill does).

INSTRUMENT="stone-raft"

force=0
[ "${1:-}" = "--force" ] && force=1

# Cloud sessions (Claude Code on the web) have no workbench or browser.
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] && exit 0
[ "$force" = 0 ] && [ "${DAISY_WORKBENCH_AUTOOPEN:-1}" = "0" ] && exit 0

repo="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
for d in "${DAISY_WORKBENCH_DIR:-}" "$repo/../daisy-workbench" "$HOME/audio_experiments/daisy-workbench"; do
  if [ -n "$d" ] && [ -f "$d/scripts/open-workbench.sh" ]; then
    timeout 8 bash "$d/scripts/open-workbench.sh" "$INSTRUMENT" 2>/dev/null
    exit 0
  fi
done
[ "$force" = 1 ] && echo "Workbench: not found. Clone jcapinha/daisy-workbench next to this repo or set DAISY_WORKBENCH_DIR."
exit 0
