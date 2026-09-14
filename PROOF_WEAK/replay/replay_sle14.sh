#!/bin/sh
set -eu
umask 077
LC_ALL=C
TZ=UTC
export LC_ALL TZ

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
package_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P)
support="$script_dir/replay_support.py"
evidence="$package_root/propositions/P-SLE14-001/evidence"
mode=${1:-verify}

case "$mode" in
  verify|full) ;;
  *) echo "usage: sh replay_sle14.sh [verify|full]" >&2; exit 64 ;;
esac

tmp_base=${TMPDIR:-/tmp}
scratch=$(mktemp -d "$tmp_base/proof-weak-sle14.XXXXXX")
trap 'rm -rf -- "$scratch"' EXIT HUP INT TERM
snapshot="$scratch/authenticated_inputs"
mkdir -p "$snapshot"
cp -- "$evidence/RUN_PLAN_v6.md" "$evidence/universal_checker_v6.cpp" \
  "$evidence/reference.out" "$evidence/reference.log" "$snapshot/"
python3 "$support" verify-file "$snapshot/RUN_PLAN_v6.md" 584227188d3ce134119ca999925ecc4cfdf24fabe0aecad248426497abe21823 2056
python3 "$support" verify-file "$snapshot/universal_checker_v6.cpp" 7e0bf65727ab68a11982be93ad6ee1e9691d73247000e158ff2572a0a687697b 10155
python3 "$support" verify-file "$snapshot/reference.out" 0235ce987bbbc72e67e1cc53d91649ee91e80110be396ad11303c8239ae0474f 829
python3 "$support" verify-file "$snapshot/reference.log" 99cd6c48d6d80dfa1e00c16f5ea127de967a374071203ed846215ef381af29c7 146

if [ "$mode" = verify ]; then
  echo "P-SLE14-001 integrity=VERIFIED"
  exit 0
fi

echo "P-SLE14-001 full replay: expected under 300 s; internal timeout 900 s; integer-only output." >&2
cxx=${CXX:-c++}
command -v "$cxx" >/dev/null 2>&1 || { echo "missing C++ compiler: $cxx" >&2; exit 69; }
mkdir -p "$scratch/EVIDENCE/R-WALSH-MAX"
cp -- "$snapshot/universal_checker_v6.cpp" "$scratch/EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.cpp"

(cd "$scratch" && "$cxx" -std=c++20 -O3 -DNDEBUG \
  EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.cpp \
  -o sle14_replay.bin </dev/null)
(cd "$scratch" && ./sle14_replay.bin >run.stdout 2>run.stderr </dev/null)
[ ! -s "$scratch/run.stderr" ] || { echo "unexpected checker stderr" >&2; exit 65; }
printf '%s\n' 'complete: partitions=65766991 result=PROVED' >"$scratch/expected.stdout"
cmp -s "$scratch/run.stdout" "$scratch/expected.stdout" || { echo "checker stdout mismatch" >&2; exit 66; }
cmp -s "$scratch/EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.out" "$snapshot/reference.out" || {
  echo "deterministic proof output mismatch" >&2; exit 66;
}
cmp -s "$scratch/EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.log" "$snapshot/reference.log" || {
  echo "deterministic proof log mismatch" >&2; exit 66;
}
echo "P-SLE14-001 full_replay=PASS"
