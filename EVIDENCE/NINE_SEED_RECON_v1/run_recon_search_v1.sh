#!/bin/sh
set -eu
cd '/Users/williamguo/Documents/codex/Levine Hat Problem'
base=EVIDENCE/NINE_SEED_RECON_v1
for path in "$base/recon_search_v1" "$base/recon_search_v1.compile.log" "$base/recon_search_v1.M1.log" "$base/recon_search_v1.run.log"; do
  if test -e "$path"; then echo "Refusing to overwrite $path" >&2; exit 90; fi
done
exec >"$base/recon_search_v1.run.log" 2>&1
date -u '+BEGIN %Y-%m-%dT%H:%M:%SZ'
shasum -a 256 STATEMENT.md CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md "$base/recon_search_v1.cpp" "$base/run_recon_search_v1.sh" "$base/PLAN_recon_search_v1.md"
clang++ -std=c++17 -O3 -Wall -Wextra -Wpedantic "$base/recon_search_v1.cpp" -o "$base/recon_search_v1" >"$base/recon_search_v1.compile.log" 2>&1
set +e
"$base/recon_search_v1" M1 120 >"$base/recon_search_v1.M1.log" 2>&1
result=$?
set -e
echo "SEARCH_EXIT $result"
shasum -a 256 "$base/recon_search_v1" "$base/recon_search_v1.compile.log" "$base/recon_search_v1.M1.log"
date -u '+END %Y-%m-%dT%H:%M:%SZ'
exit "$result"
