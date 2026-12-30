#!/usr/bin/env bash
# Says where Seshat stands on this machine. Changes nothing, and never prints a key.
#   bash status.sh [PATH_TO_SESHAT]
set -u

say() { printf '%-14s %s\n' "$1" "$2"; }
is_seshat() { [ -f "$1/packages/orchestrator/src/cli.ts" ] && [ -f "$1/scripts/setup.sh" ]; }

say "system" "$(uname -s) $(uname -m)"
for tool in git node pnpm lake; do
  if command -v "$tool" >/dev/null 2>&1; then
    case $tool in
      lake) say "$tool" "found" ;;
      git) say "$tool" "$(git --version | cut -d' ' -f3)" ;;
      *) say "$tool" "$("$tool" --version 2>/dev/null | head -1)" ;;
    esac
  else
    say "$tool" "missing"
  fi
done
if command -v bwrap >/dev/null 2>&1; then say "sandbox" "bubblewrap"
elif command -v docker >/dev/null 2>&1; then say "sandbox" "docker (must be running)"
else say "sandbox" "missing: no result can be certified"; fi

found=""
for dir in "${1:-}" "${SESHAT_DIR:-}" "$PWD" "$(git rev-parse --show-toplevel 2>/dev/null)" ./seshat "$HOME/seshat" "$HOME/src/seshat" "$HOME/code/seshat" "$HOME/projects/seshat" "$HOME/dev/seshat"; do
  if [ -n "$dir" ] && is_seshat "$dir"; then found="$(cd "$dir" && pwd)"; break; fi
done
if [ -z "$found" ]; then
  say "disk free" "$(df -Ph "$HOME" | awk 'NR==2 {print $4}') in the home folder"
  say "seshat" "no checkout found (give its path as an argument if there is one)"
  exit 0
fi

say "seshat" "$found"
say "disk free" "$(df -Ph "$found" | awk 'NR==2 {print $4}')"
[ -d "$found/node_modules" ] && say "packages" "installed" || say "packages" "missing: scripts/setup.sh"
[ -d "$found/lean/env/base" ] && say "lean env" "present (doctor says if it is built)" || say "lean env" "missing: scripts/setup.sh"
if [ -f "$found/.env" ]; then
  # Names of the variables that have a value, not the values
  keys="$(sed -nE 's/^[[:space:]]*(export[[:space:]]+)?([A-Z0-9_]+_API_KEY)[[:space:]]*=[[:space:]]*["'\'']?[^"'\''[:space:]#].*/\2/p' "$found/.env" | grep -v '^LEAN_SERVER_' | sort -u | tr '\n' ' ')"
  say "model keys" "${keys:-none in .env}"
else
  say "model keys" "no .env file"
fi
if command -v curl >/dev/null 2>&1; then
  if curl -s -o /dev/null -m 3 "${LEAN_SERVER_API_URL:-http://127.0.0.1:8000}"; then say "lean server" "answers"; else say "lean server" "not running: scripts/kimina.sh --watch"; fi
fi
say "next" "cd \"$found\" && pnpm harness doctor"
