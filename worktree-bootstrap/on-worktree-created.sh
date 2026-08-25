#!/usr/bin/env bash
set -euo pipefail

if [[ "${HERDR_PLUGIN_EVENT:-}" != "worktree.created" ]]; then
  printf 'Unexpected plugin event: %s\n' "${HERDR_PLUGIN_EVENT:-<unset>}" >&2
  exit 1
fi

if [[ -z "${HERDR_PANE_ID:-}" ]]; then
  printf 'HERDR_PANE_ID is not set for the created worktree\n' >&2
  exit 1
fi

herdr_bin="${HERDR_BIN_PATH:-herdr}"
exec "$herdr_bin" pane run "$HERDR_PANE_ID" "wt hook pre-start"
