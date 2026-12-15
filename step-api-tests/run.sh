#!/usr/bin/env bash
# Runs the black-box API tests against a running Step server.
#
#   ./run.sh                          run everything against base_url from vars/local.env
#   ./run.sh -u http://host:8080      run against another server (same files, no edits)
#   ./run.sh hurl/bible hurl/search   run only these folders or files
#   BASE_URL=http://host:8080 ./run.sh
#
# Extra Hurl options can be passed after "--", for example: ./run.sh -- --report-junit out.xml
set -euo pipefail
cd "$(dirname "$0")"

base_url=""
targets=()
hurl_args=()
while [ $# -gt 0 ]; do
  case "$1" in
    -u|--url) base_url="$2"; shift 2 ;;
    --) shift; hurl_args=("$@"); break ;;
    *) targets+=("$1"); shift ;;
  esac
done
[ -z "$base_url" ] && base_url="${BASE_URL:-}"
if [ -z "$base_url" ]; then
  base_url=$(sed -n 's/^base_url=//p' vars/local.env | head -1)
fi
base_url="${base_url%/}"

command -v hurl >/dev/null 2>&1 || { echo "ERROR: the Hurl CLI is not installed (https://hurl.dev, tested with 8.1.0)." >&2; exit 2; }

# 1. no test may call an excluded (side-effect) endpoint
if grep -rnE '^(GET|POST|PUT|DELETE) .*(/rest/(setup|support|user|internationalJson)/|getAllInstallableModules|addDirectoryInstaller|/config\.jsp)' hurl; then
  echo "ERROR: a test calls an excluded endpoint (see README, 'Excluded endpoints')." >&2
  exit 3
fi

# 2. a server must answer
if ! curl -fsS --max-time 10 -o /dev/null "$base_url/rest/module/getAllModules"; then
  echo "ERROR: no Step server answered at $base_url (GET /rest/module/getAllModules failed)." >&2
  echo "Start Step first (see README.md, 'Start the baseline server'), or pass -u <url>." >&2
  exit 2
fi

# 3. run
if [ ${#targets[@]} -eq 0 ]; then targets=(hurl); fi
files=()
for t in "${targets[@]}"; do
  if [ -d "$t" ]; then while IFS= read -r f; do files+=("$f"); done < <(find "$t" -name '*.hurl' | sort)
  else files+=("$t"); fi
done
# 4. skip files that need a module this server does not have ("# requires-modules: A,B" on the first lines)
# STEP_TEST_NOT_INSTALLED="ESV_th" lists modules to treat as missing although the server has them (CI registers a KJV copy as ESV_th)
installed=$(curl -fsS --max-time 20 "$base_url/rest/module/getAllModules" | python3 -c 'import sys,json,os
skip = set(os.environ.get("STEP_TEST_NOT_INSTALLED", "").replace(",", " ").split())
for m in json.load(sys.stdin):
    if m["initials"] not in skip: print(m["initials"])')
# a file may also say "# requires-data: timeline": the timeline events are only in the prebuilt entity index that the
# STEP team ships, so a server that built its own index from the loader has none (probe: one period must return events)
has_timeline=$(curl -fsS --max-time 20 "$base_url/rest/timeline/getEventsInPeriod/-1000/-900" 2>/dev/null | python3 -c 'import sys,json
try:
    d = json.load(sys.stdin)
    print("yes" if isinstance(d, list) and d else "no")
except Exception: print("no")' || echo no)
runnable=()
for f in "${files[@]}"; do
  data=$(head -5 "$f" | sed -n 's/^# *requires-data: *//p' | tr -d '\r' | tr ',' ' ')
  if [ -n "$data" ] && [ "$data" = "timeline" ] && [ "$has_timeline" != "yes" ]; then echo "SKIP $f (timeline data not available)"; continue; fi
  need=$(head -5 "$f" | sed -n 's/^# *requires-modules: *//p' | tr -d '\r' | tr ',' ' ')
  missing=""
  for m in $need; do echo "$installed" | grep -qx "$m" || missing="$missing $m"; done
  if [ -n "$missing" ]; then echo "SKIP $f (module not installed:$missing)"; else runnable+=("$f"); fi
done
files=(${runnable[@]+"${runnable[@]}"})
[ ${#files[@]} -eq 0 ] && { echo "Nothing to run."; exit 0; }
echo "Running ${#files[@]} files against $base_url"
exec hurl --test --variable "base_url=$base_url" ${hurl_args[@]+"${hurl_args[@]}"} "${files[@]}"
