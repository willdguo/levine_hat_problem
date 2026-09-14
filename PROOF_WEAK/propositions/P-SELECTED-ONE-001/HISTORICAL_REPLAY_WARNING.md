# Do not invoke the sealed historical replay directly

`REPLAY_v2.sh` is retained byte-for-byte because it belongs to the immutable promoted proposition
package. It is historical provenance, is intentionally non-executable in this release, and must not
be run: it uses the platform `tar` command without the publication wrapper's fail-closed member
validation.

Use only the package-root wrapper:

```sh
sh replay/replay_selected_one.sh verify
sh replay/replay_selected_one.sh full
```

That wrapper authenticates the sealed package and every archive member, accepts regular safe paths
only, extracts from one immutable in-memory archive snapshot, never invokes `REPLAY_v2.sh`, rebuilds
the three exact checks in a private temporary directory, and authenticates every decisive output.
