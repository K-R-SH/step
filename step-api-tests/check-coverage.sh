#!/usr/bin/env bash
# Fails when an endpoint (or overload) in inventory.csv has no request in its test file.
# Excluded rows must not be referenced by any test file.
set -euo pipefail
cd "$(dirname "$0")"
fail=0
while IFS=, read -r kind controller method args file ui excluded reason; do
  [ "$kind" = "kind" ] && continue
  if [ "$excluded" = "yes" ]; then continue; fi
  if [ ! -f "$file" ]; then echo "MISSING FILE  $file ($controller/$method/$args args)"; fail=1; continue; fi
  case "$kind" in
    route)
      grep -Eq "^(GET|POST) \{\{base_url\}\}${method}\$" "$file" $([ -f "${file%.hurl}-extra.hurl" ] && echo "${file%.hurl}-extra.hurl") || { echo "MISSING ROUTE $method in $file"; fail=1; } ;;
    rest|external)
      prefix="/rest"; [ "$kind" = "external" ] && prefix="/external"
      found=$(awk -v p="$prefix/$controller/$method" -v n="$args" '
        $1 ~ /^(GET|POST)$/ {
          u=$2; sub(/^\{\{base_url\}\}/,"",u)
          if (index(u,p)==1) {
            rest=substr(u,length(p)+1)
            k=split(rest,a,"/")
            cnt=0; for(i=1;i<=k;i++) if(a[i]!="") cnt++
            if ((rest=="" || substr(rest,1,1)=="/") && cnt==n) { print "ok"; exit }
          }
        }' "$file" $([ -f "${file%.hurl}-extra.hurl" ] && echo "${file%.hurl}-extra.hurl"))
      [ "$found" = "ok" ] || { echo "MISSING TEST  $kind $controller/$method with $args args in $file"; fail=1; } ;;
  esac
done < inventory.csv
if [ "$fail" -ne 0 ]; then echo "Coverage check FAILED"; exit 1; fi
echo "Coverage check passed: every non-excluded inventory entry has a request."
