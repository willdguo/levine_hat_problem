#!/bin/sh
set -eu
umask 077
LC_ALL=C
TZ=UTC
export LC_ALL TZ

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
package_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P)
support="$script_dir/replay_support.py"
proposition="$package_root/propositions/P-ZSC-FP-001"
mode=${1:-verify}

case "$mode" in
  verify|full) ;;
  *) echo "usage: sh replay_zsc_fp.sh [verify|full]" >&2; exit 64 ;;
esac

tmp_base=${TMPDIR:-/tmp}
scratch=$(mktemp -d "$tmp_base/proof-weak-zsc-fp.XXXXXX")
trap 'rm -rf -- "$scratch"' EXIT HUP INT TERM
snapshot="$scratch/authenticated_inputs"
mkdir -p "$snapshot"
cp -- "$proposition/EVIDENCE_ARCHIVE_v3.tar" "$snapshot/EVIDENCE_ARCHIVE_v3.tar"
cp -- "$proposition/EVIDENCE_MANIFEST_v3.json" "$snapshot/EVIDENCE_MANIFEST_v3.json"
archive="$snapshot/EVIDENCE_ARCHIVE_v3.tar"
manifest="$snapshot/EVIDENCE_MANIFEST_v3.json"
python3 "$support" verify-file "$manifest" 51549e42b282637563584df1e477e6e94ece958cda8b0abbdddd4d4db5085f24 7144
python3 "$support" verify-file "$archive" 398fc130c784fb9be822184ceef2bf77c61545cf1d7c5e5ef8c8138fbd0c2c63 5068800
python3 "$support" safe-extract-json "$archive" "$manifest" "$scratch/evidence" \
  51549e42b282637563584df1e477e6e94ece958cda8b0abbdddd4d4db5085f24 7144

if [ "$mode" = verify ]; then
  echo "P-ZSC-FP-001 integrity=VERIFIED"
  exit 0
fi

echo "P-ZSC-FP-001 full replay: historical compile+census+frontier was under 13 s; internal census timeout 1800 s; declared planning memory 2 GiB." >&2
cxx=${CXX:-c++}
command -v "$cxx" >/dev/null 2>&1 || { echo "missing C++ compiler: $cxx" >&2; exit 69; }
command -v python3 >/dev/null 2>&1 || { echo "missing Python 3" >&2; exit 69; }

"$cxx" -std=c++20 -O3 -Wall -Wextra -pedantic \
  "$scratch/evidence/source/kill_union_census_v3.cpp" \
  -o "$scratch/zsc_fp_census.bin" </dev/null
"$scratch/zsc_fp_census.bin" \
  "$scratch/evidence/inputs/direct_wave4_s15_g7_core_interface_v5.txt" \
  "$scratch/rebuilt.out" "$scratch/rebuilt.cert" "$scratch/rebuilt.additions" \
  >"$scratch/run.stdout" 2>"$scratch/run.stderr" </dev/null
[ ! -s "$scratch/run.stderr" ] || { echo "unexpected census stderr" >&2; exit 65; }
printf '%s\n' 'result=OMITTED_NONSHARP_LOW_LOSS_FOUND exception_relations=8961652 exception_orbits=8263' >"$scratch/expected.stdout"
cmp -s "$scratch/run.stdout" "$scratch/expected.stdout" || { echo "census stdout mismatch" >&2; exit 66; }
cmp -s "$scratch/rebuilt.out" "$scratch/evidence/results/kill_union_census_v3.out" || {
  echo "deterministic census output mismatch" >&2; exit 66;
}
cmp -s "$scratch/rebuilt.additions" "$scratch/evidence/results/kill_augmented_additions_v3.txt" || {
  echo "deterministic additions mismatch" >&2; exit 66;
}
python3 "$support" normalize-zsc-certificate "$scratch/rebuilt.cert" "$scratch/rebuilt.cert.math"
python3 "$support" normalize-zsc-certificate "$scratch/evidence/results/kill_union_census_v3.cert" "$scratch/reference.cert.math"
cmp -s "$scratch/rebuilt.cert.math" "$scratch/reference.cert.math" || {
  echo "mathematical certificate mismatch after removing only elapsed/RSS fields" >&2; exit 66;
}

legacy="$scratch/legacy"
mkdir -p "$legacy/EVIDENCE/R-ZEROSHARP-COMP" "$legacy/EVIDENCE/R-DIRECT-CERT"
cp -- "$scratch/evidence/inputs/direct_wave4_s15_g7_core_interface_v5.txt" \
  "$legacy/EVIDENCE/R-DIRECT-CERT/direct_wave4_s15_g7_core_interface_v5.txt"
cp -- "$scratch/rebuilt.additions" \
  "$legacy/EVIDENCE/R-ZEROSHARP-COMP/kill_augmented_additions_v3.txt"
cp -- "$scratch/evidence/reconciliation/kill_reconciliation_v4.out" \
  "$legacy/EVIDENCE/R-ZEROSHARP-COMP/kill_reconciliation_v4.out"
python3 "$support" relocate-emitter \
  "$scratch/evidence/source/emit_safe_frontier_v5.py" \
  "$legacy/EVIDENCE/R-ZEROSHARP-COMP/emit_safe_frontier_v5.py" "$legacy"
(cd "$legacy" && python3 EVIDENCE/R-ZEROSHARP-COMP/emit_safe_frontier_v5.py \
  >"$scratch/emitter.stdout" 2>"$scratch/emitter.stderr" </dev/null)
[ ! -s "$scratch/emitter.stderr" ] || { echo "unexpected frontier-emitter stderr" >&2; exit 65; }
cmp -s "$legacy/EVIDENCE/R-ZEROSHARP-COMP/safe_zero_sharp_frontier_v5.txt" \
  "$scratch/evidence/frontier/safe_zero_sharp_frontier_v5.txt" || {
  echo "canonical frontier mismatch" >&2; exit 66;
}
cmp -s "$legacy/EVIDENCE/R-ZEROSHARP-COMP/safe_zero_sharp_frontier_v5.cert" \
  "$scratch/evidence/frontier/safe_zero_sharp_frontier_v5.cert" || {
  echo "frontier certificate mismatch" >&2; exit 66;
}
echo "P-ZSC-FP-001 full_replay=PASS"
