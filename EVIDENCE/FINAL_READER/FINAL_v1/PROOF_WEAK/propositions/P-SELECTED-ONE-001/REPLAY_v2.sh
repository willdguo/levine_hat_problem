#!/bin/sh
set -eu

package_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
mode=${1:-verify}

case "$mode" in
  verify|full) ;;
  *) echo "usage: sh REPLAY_v1.sh [verify|full]" >&2; exit 64 ;;
esac

(cd "$package_dir" && shasum -a 256 -c PACKAGE_MANIFEST_v2.sha256)

scratch=$(mktemp -d "${TMPDIR:-/tmp}/rwalsh-selected-one-001.XXXXXX")
trap 'rm -rf "$scratch"' EXIT HUP INT TERM
tar -xf "$package_dir/EVIDENCE_ARCHIVE_v2.tar" -C "$scratch"
(cd "$scratch" && shasum -a 256 -c "$package_dir/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256")

if [ "$mode" = verify ]; then
  echo "integrity=VERIFIED"
  exit 0
fi

cxx=${CXX:-c++}
flags='-std=c++20 -O3 -DNDEBUG -pthread'
evidence=EVIDENCE/R-WALSH-MAX

cd "$scratch"

$cxx $flags "$evidence/wave19_catalog_probe_v3.cpp" -o "$scratch/catalog_probe_replay.bin"
"$scratch/catalog_probe_replay.bin" </dev/null

perl "$evidence/wave19_uniform_edge_cover_v3_filter.pl" \
  <"$evidence/wave19_uniform_edge_cover_v2.cpp" \
  >"$evidence/wave19_uniform_edge_cover_v3_replay.cpp"
$cxx $flags "$evidence/wave19_uniform_edge_cover_v3_replay.cpp" \
  -o "$scratch/uniform_edge_cover_replay.bin"
"$scratch/uniform_edge_cover_replay.bin" </dev/null

perl "$evidence/wave19_independent_outer_check_v2_filter.pl" \
  <"$evidence/wave19_independent_outer_check_v1.cpp" \
  >"$evidence/wave19_independent_outer_check_v2_replay.cpp"
$cxx $flags "$evidence/wave19_independent_outer_check_v2_replay.cpp" \
  -o "$scratch/independent_outer_replay.bin"
"$scratch/independent_outer_replay.bin" </dev/null

check_output() {
  path=$1
  want=$(awk -v p="$path" '$2==p {print $1}' \
    "$package_dir/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256")
  [ -n "$want" ] || { echo "missing reference digest: $path" >&2; exit 65; }
  got=$(shasum -a 256 "$path" | awk '{print $1}')
  [ "$got" = "$want" ] || {
    echo "replay mismatch: $path" >&2
    echo "want=$want" >&2
    echo "got=$got" >&2
    exit 66
  }
}

for path in \
  "$evidence/wave19_catalog_probe_v1.out" \
  "$evidence/wave19_catalog_probe_v1.log" \
  "$evidence/wave19_catalog_probe_v1.cert" \
  "$evidence/wave19_uniform_edge_cover_v3.out" \
  "$evidence/wave19_uniform_edge_cover_v3.log" \
  "$evidence/wave19_uniform_edge_cover_v3.cert" \
  "$evidence/wave19_uniform_edge_cover_v3.witness" \
  "$evidence/wave19_uniform_edge_cover_v3.per_skeleton.cert" \
  "$evidence/wave19_independent_outer_check_v2.out" \
  "$evidence/wave19_independent_outer_check_v2.log" \
  "$evidence/wave19_independent_outer_check_v2.cert"
do
  check_output "$path"
done

echo "full_reconstruction=RECONCILED"
