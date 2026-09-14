# Building and checking the weak-bound supplement

All commands below are offline and relocatable. Run the displayed relative commands from the root
of the extracted `PROOF_WEAK` folder. The replay commands never write into a proposition directory:
compilation and reconstruction take place in fresh private temporary directories, standard input
is closed, and temporary files are removed on exit. The separate paper-build command writes only
the named PDF and ordinary TeX build products under `output/pdf/`.

## Release assembly

The release assembler must finish the paper, audits, proposition copies, notices, and PDF before
creating the outer manifest. From the package root, run:

```sh
sh replay/build_manifest.sh
```

Before hashing, the release gate requires the promoted theorem record, final named PDF, public
statement, exact candidate/audits, and all replay-critical files for the three proposition packages.
It rejects the known authoring paths `internal/` and `output/rendered/`, every nonfinal entry under
`output/pdf/`, named TeX auxiliary suffixes, symlinks, and special files. The assembler first regenerates
`INVENTORY.tsv` and runs all three proposition integrity modes, so no package lacking a directly
consumed replay input can be sealed; inventory verification rejects a stale role/hash table.
`MANIFEST.sha256` then
binds every ordinary release file except itself, in byte-sorted relative-path order. Re-run it after any
authorized package edit; never edit the manifest by hand. The final deposit should also publish one
SHA-256 digest of the complete archive outside that archive, because an internal verifier cannot
bootstrap trust in its own bytes.

## Fast integrity check

```sh
sh replay/verify_all.sh verify
```

This authenticates the complete outer package, both evidence archives, every archived member, and
the sealed selected-one package. It rejects absolute paths, `..`, duplicate members, links,
nonregular tar members, member-set differences, unmanifested package files, and checksum or size
mismatches. It performs no exhaustive mathematical enumeration. Expected wall time is under one
minute on a contemporary workstation, with less than 100 MiB of working storage.

## Full replay

```sh
sh replay/verify_all.sh full
```

The explicit `full` argument is required; there is no interactive prompt. The command first repeats
all integrity checks, then rebuilds and runs three proposition checks:

| replay | historical/expected time | enforced internal limit | planning memory bound |
|---|---:|---:|---:|
| `P-SLE14-001` | rehearsal 4.1 seconds; plan says under 300 | 900 seconds | expected below 256 MiB |
| `P-SELECTED-ONE-001` | rehearsal about 85 seconds; three sequential exact checks | 300 + 900 + 600 seconds | declared 2 GiB; not wrapper-enforced |
| `P-ZSC-FP-001` | rehearsal 12.6 seconds; historical run under 13 | 1,800 seconds for census | declared 2 GiB; not wrapper-enforced |

The complete rehearsal took under two minutes on the recorded assembly host. Allow about 40 minutes
on an unfamiliar current desktop; the conservative sum of all internal timeouts plus compilation is
about 80 minutes. Allow 2 GiB RAM and 500 MiB temporary disk. The memory figures are planning
bounds, not limits enforced by these portable wrappers and not mathematical assumptions. A nonzero
exit, enforced internal time/arithmetic cap, unexpected proof-program stderr, or output mismatch
fails the replay; an operating-system resource failure likewise establishes no claim. Compiler
warnings may be displayed and are not mathematical output.

The SLE14 replay compares its complete deterministic output and log. The selected-one replay uses
only the fail-closed authenticated extraction and reauthenticates all 109 members after rebuilding
the declared decisive outputs; the sealed historical raw-tar script is never invoked. The fixed-plane replay compares the census output and orbit
additions byte-for-byte, compares every mathematical certificate field after deleting only the
single `peak_rss_kib` and `elapsed_seconds` fields, and regenerates the canonical frontier and its
certificate byte-for-byte. Compiler binaries, binary hashes, timing, and RSS are not proof outputs.

## Individual commands

Each wrapper supports `verify` and `full`:

```sh
sh replay/replay_sle14.sh verify
sh replay/replay_selected_one.sh verify
sh replay/replay_zsc_fp.sh verify
```

Replace `verify` with `full` for only that proposition. Set `CXX` to the name or absolute path of a
single C++ compiler executable if `c++` is not desired; compiler flags are fixed by the wrappers.
No wrapper downloads dependencies or contacts a network service.

## Paper build

The final paper source is built separately from the finite replays. With a TeX Live installation
providing `latexmk` and `pdflatex`, the release assembler's command is expected to be:

```sh
latexmk -pdf -jobname=proof_weak -interaction=nonstopmode -halt-on-error \
  -outdir=output/pdf latex/main.tex
```

The deposited PDF must then be rendered page-by-page and text-extracted for visual and semantic QA,
using the exact temporary-directory commands in the package README. Move any TeX build products
other than `proof_weak.pdf` out of `output/pdf/` before invoking `build_manifest.sh`; the release
gate permits only the final PDF in that directory.
