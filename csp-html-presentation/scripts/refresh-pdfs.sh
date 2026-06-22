#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill_dir="$(cd "$script_dir/.." && pwd)"

pwcli="${PWCLI:-${CODEX_HOME:-$HOME/.codex}/skills/playwright/scripts/playwright_cli.sh}"

if [[ -x "$pwcli" || -f "$pwcli" ]]; then
  pwcmd=(bash "$pwcli")
else
  pwcmd=(npx --yes --package @playwright/cli playwright-cli)
fi

if [[ "$#" -gt 0 ]]; then
  html_files=("$@")
else
  html_files=()
  while IFS= read -r html_file; do
    html_files+=("$html_file")
  done < <(find "$skill_dir" -type f -name "*.html" | sort)
fi

if [[ "${#html_files[@]}" -eq 0 ]]; then
  echo "No HTML files found." >&2
  exit 1
fi

port="$(python - <<'PY'
import socket

with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
    s.bind(("127.0.0.1", 0))
    print(s.getsockname()[1])
PY
)"

server_pid=""
server_log="$(mktemp "${TMPDIR:-/tmp}/csp-html-presentation-pdf-server.XXXXXX.log")"
cleanup() {
  if [[ -n "${server_pid:-}" ]]; then
    kill "$server_pid" >/dev/null 2>&1 || true
    wait "$server_pid" >/dev/null 2>&1 || true
  fi
  if [[ -n "${server_log:-}" ]]; then
    rm -f "$server_log" >/dev/null 2>&1 || true
  fi
  "${pwcmd[@]}" close >/dev/null 2>&1 || true
}
trap cleanup EXIT

python -m http.server "$port" --bind 127.0.0.1 --directory / >"$server_log" 2>&1 &
server_pid="$!"

python - "$port" "${html_files[@]}" <<'PY' | while IFS=$'\t' read -r html url pdf pdf_js; do
import json
import pathlib
import sys
import urllib.parse

port = sys.argv[1]
for raw in sys.argv[2:]:
    path = pathlib.Path(raw).expanduser().resolve()
    if path.suffix.lower() != ".html":
        raise SystemExit(f"Not an HTML file: {path}")
    if not path.exists():
        raise SystemExit(f"HTML file does not exist: {path}")
    url = "http://127.0.0.1:" + port + urllib.parse.quote(str(path))
    pdf = path.with_suffix(".pdf")
    print(f"{path}\t{url}\t{pdf}\t{json.dumps(str(pdf))}")
PY
  echo "Refreshing PDF: $pdf"
  "${pwcmd[@]}" open "$url" >/dev/null
  "${pwcmd[@]}" run-code "async (page) => { await page.pdf({ path: $pdf_js, printBackground: true, preferCSSPageSize: true }); }" >/dev/null
done
