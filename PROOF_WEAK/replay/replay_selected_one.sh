#!/bin/sh
set -eu
umask 077
LC_ALL=C
TZ=UTC
export LC_ALL TZ

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
package_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P)
support="$script_dir/replay_support.py"
source_proposition="$package_root/propositions/P-SELECTED-ONE-001"
mode=${1:-verify}

case "$mode" in
  verify|full) ;;
  *) echo "usage: sh replay_selected_one.sh [verify|full]" >&2; exit 64 ;;
esac

tmp_base=${TMPDIR:-/tmp}
scratch=$(mktemp -d "$tmp_base/proof-weak-selected-one.XXXXXX")
trap 'rm -rf -- "$scratch"' EXIT HUP INT TERM
proposition="$scratch/sealed_proposition"
mkdir -p "$proposition"
for name in \
  CADENCE_RESET_v2.md CANDIDATE_PROOF_v2.md CLAIM_CONTRACT_v2.md \
  EVIDENCE_ARCHIVE_CONTENTS_v2.sha256 EVIDENCE_ARCHIVE_v2.tar \
  FREEZE_EVIDENCE_v2.py FREEZE_RUN_v2.out PACKAGE_MANIFEST_v2.sha256 \
  PACKAGE_SEAL_v2.sha256 PREAUDIT_RECONSTRUCTION_BRIEF_v2.md \
  PROMOTED_DEPENDENCIES_v2.md README_v2.md REPLAY_v2.sh
do
  cp -- "$source_proposition/$name" "$proposition/$name"
done
python3 "$support" verify-file "$proposition/PACKAGE_MANIFEST_v2.sha256" 74ed347952f9fb8eef3d8a14657aeeee0902876b4efcb4983c4ac0ba48e29ec6 979
python3 "$support" verify-file "$proposition/PACKAGE_SEAL_v2.sha256" db3be5d4954f721f44e0ddec9c23c1a440dad99e31cd1f821e152447a13dda8e 993
python3 "$support" verify-sha-list "$proposition" "$proposition/PACKAGE_MANIFEST_v2.sha256"
python3 "$support" verify-sha-list "$proposition" "$proposition/PACKAGE_SEAL_v2.sha256"
python3 "$support" safe-extract-sha \
  "$proposition/EVIDENCE_ARCHIVE_v2.tar" \
  "$proposition/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256" \
  "$scratch/authenticated_archive" \
  b7eb5521ddf3df2949d354c156a6f4234e886237d25d5d1e06e8c061d3971487 4751360 \
  ac5785c6d2d17a306a012c579b84ca16bf65fa41f72df6060924875e14ea219c 13217

if [ "$mode" = verify ]; then
  echo "P-SELECTED-ONE-001 integrity=VERIFIED"
  exit 0
fi

echo "P-SELECTED-ONE-001 full replay: three exact C++20 checks; conservative internal-timeout sum 1800 s; declared planning memory 2 GiB." >&2
cxx=${CXX:-c++}
command -v "$cxx" >/dev/null 2>&1 || { echo "missing C++ compiler: $cxx" >&2; exit 69; }
command -v perl >/dev/null 2>&1 || { echo "missing Perl" >&2; exit 69; }

# Work only from the already authenticated, link-free extraction above.  The sealed historical
# REPLAY_v2.sh is retained as provenance but is not invoked because it performs a second raw-tar
# extraction.  These are its three mathematical rebuilds, with compiler paths quoted and every
# program's unexpected stdout/stderr rejected.
work="$scratch/authenticated_archive"
evidence="$work/EVIDENCE/R-WALSH-MAX"
flags='-std=c++20 -O3 -DNDEBUG -pthread'

"$cxx" $flags "$evidence/wave19_catalog_probe_v3.cpp" \
  -o "$scratch/catalog_probe_replay.bin"
(cd "$work" && "$scratch/catalog_probe_replay.bin" </dev/null \
  >"$scratch/catalog.stdout" 2>"$scratch/catalog.stderr")
[ ! -s "$scratch/catalog.stdout" ] || { echo "unexpected catalog-probe stdout" >&2; exit 65; }
[ ! -s "$scratch/catalog.stderr" ] || { echo "unexpected catalog-probe stderr" >&2; exit 65; }

perl "$evidence/wave19_uniform_edge_cover_v3_filter.pl" \
  <"$evidence/wave19_uniform_edge_cover_v2.cpp" \
  >"$scratch/wave19_uniform_edge_cover_v3_replay.cpp"
"$cxx" $flags -I"$evidence" "$scratch/wave19_uniform_edge_cover_v3_replay.cpp" \
  -o "$scratch/uniform_edge_cover_replay.bin"
(cd "$work" && "$scratch/uniform_edge_cover_replay.bin" </dev/null \
  >"$scratch/uniform.stdout" 2>"$scratch/uniform.stderr")
[ ! -s "$scratch/uniform.stdout" ] || { echo "unexpected uniform-cover stdout" >&2; exit 65; }
[ ! -s "$scratch/uniform.stderr" ] || { echo "unexpected uniform-cover stderr" >&2; exit 65; }

perl "$evidence/wave19_independent_outer_check_v2_filter.pl" \
  <"$evidence/wave19_independent_outer_check_v1.cpp" \
  >"$scratch/wave19_independent_outer_check_v2_replay.cpp"
"$cxx" $flags -I"$evidence" "$scratch/wave19_independent_outer_check_v2_replay.cpp" \
  -o "$scratch/independent_outer_replay.bin"
(cd "$work" && "$scratch/independent_outer_replay.bin" </dev/null \
  >"$scratch/outer.stdout" 2>"$scratch/outer.stderr")
[ ! -s "$scratch/outer.stdout" ] || { echo "unexpected independent-check stdout" >&2; exit 65; }
[ ! -s "$scratch/outer.stderr" ] || { echo "unexpected independent-check stderr" >&2; exit 65; }

# The complete 109-member manifest now authenticates every regenerated decisive output, rather
# than selecting a permissive subset.
python3 "$support" verify-sha-list \
  "$work" "$proposition/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256"
echo "P-SELECTED-ONE-001 full_replay=PASS"
