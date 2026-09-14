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

python3 "$script_dir/build_inventory.py"
sh "$script_dir/replay_sle14.sh" verify </dev/null
sh "$script_dir/replay_selected_one.sh" verify </dev/null
sh "$script_dir/replay_zsc_fp.sh" verify </dev/null
python3 "$support" release-gate "$package_root"
python3 "$support" build-manifest "$package_root" "$manifest"
python3 "$support" verify-package "$package_root" "$manifest"
python3 "$script_dir/build_inventory.py" --check
echo "wrote and verified $manifest"
