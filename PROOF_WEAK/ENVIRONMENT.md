# Replay environment

## Portable requirements

The replay layer has no network dependency and uses only:

- a conventional BSD- or GNU-style Unix shell environment with `sh`, `cmp`, `cp`, `mktemp`, and
  ordinary file utilities (the scripts are intentionally conservative but do not claim strict
  POSIX-only utility syntax);
- Python 3.10 or newer, standard library only (`hashlib`, `json`, `pathlib`, and `tarfile`);
- a GCC- or Clang-compatible C++20 compiler with `unsigned __int128`, the builtins used by the
  distributed sources, and its standard library;
- Perl 5 for the two authenticated selected-one source filters; and
- a Unix runtime providing `alarm(2)`, `getrusage(2)`, and pthread support.

The wrappers force `LC_ALL=C`, `TZ=UTC`, a private-file umask, closed standard input, fresh temporary
directories, and fixed compile flags. They execute no network client. All archive bytes and member
manifests are authenticated before archived source is compiled or interpreted. Tar extraction is
performed by the package's fail-closed Python helper, which accepts regular files only and rejects
absolute, parent-traversing, duplicate, linked, special, missing, or extra members.

The fixed-plane JSON's deterministic-tar declaration is authenticated and schema-checked but is
informational rather than a theorem premise. The separately pinned whole-archive SHA-256 fixes all
tar-header and metadata bytes; mathematical acceptance uses the exact safe member set, sizes, and
content digests.

No historical executable and no historical raw-tar extraction script is trusted or run. Locally
compiled binary bytes may vary by compiler and platform; acceptance compares only deterministic
mathematical text outputs and explicitly normalized timing/RSS fields. Compiler diagnostics may be
displayed, while unexpected stderr from a proof program fails the relevant wrapper.

## Assembly host recorded on 2026-08-24

- OS: macOS 26.3.1 (build 25D771280a), Darwin kernel 25.3.0
- architecture: arm64
- compiler: Apple clang 17.0.0 (`clang-1700.6.4.2`), target `arm64-apple-darwin25.3.0`
- Python: 3.11.5
- Perl: 5.34.1, `darwin-thread-multi-2level`
- shell available for checking: GNU bash 3.2.57; scripts use POSIX `sh` syntax
- archive utility observed during assembly: bsdtar 3.5.3 / libarchive 3.7.4 (not used for safe
  extraction by the publication wrappers)
- checksum utility observed during assembly: `shasum` 6.02 (the wrappers use Python SHA-256)

The assembly machine is provenance, not a required premise. The evidence's historical fixed-plane
run used Apple clang and completed the compile in about 2.02 seconds, the census in about 9.52
seconds with about 54,112 KiB peak RSS, and the frontier emitter in about 0.59 seconds.

## Reproduction boundaries

No OCI/container image is distributed in this folder, so there is no immutable base-image digest
to claim. A repository or archival release that promises bit-for-bit operating-system closure
should add a small container recipe pinned by digest and then rebuild `MANIFEST.sha256`. This is an
environmental reproducibility enhancement: exact mathematical acceptance already ignores compiled
binary hashes and nondeterministic resource telemetry.

For clean-room recording, capture these commands immediately before a full replay:

```sh
uname -a
c++ --version
python3 --version
perl -v
```

Also record the outer deposit digest, `MANIFEST.sha256` digest, command exit code, wall/CPU time,
peak RAM, and temporary-disk high-water mark. The proposition sources enforce their own finite-domain
and arithmetic caps; a resource failure exits nonzero and establishes no claim.
