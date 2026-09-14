#!/bin/sh
set -eu
umask 077
LC_ALL=C
TZ=UTC
export LC_ALL TZ

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
package_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P)
support="$script_dir/replay_support.py"
manifest="$package_root/MANIFEST.sha256"
mode=${1:-verify}

case "$mode" in
  verify|full) ;;
  *) echo "usage: sh verify_all.sh [verify|full]" >&2; exit 64 ;;
esac

[ -f "$manifest" ] || {
  echo "missing MANIFEST.sha256; the release assembler must run build_manifest.sh after the package is frozen" >&2
  exit 66
}
python3 "$support" release-gate "$package_root"
python3 "$support" verify-package "$package_root" "$manifest"
python3 "$script_dir/build_inventory.py" --check
echo "outer package integrity=VERIFIED"

sh "$script_dir/replay_sle14.sh" "$mode" </dev/null
sh "$script_dir/replay_selected_one.sh" "$mode" </dev/null
sh "$script_dir/replay_zsc_fp.sh" "$mode" </dev/null
echo "PROOF_WEAK replay mode=$mode result=PASS"
