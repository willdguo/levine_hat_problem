# Frozen interim dense-band envelope

The ZIP named by the SHA-256 of its enclosed `provisional-envelope.json` preserves the selected receipt bytes, candidate duals and three nested campaign input manifests. Archived duals remain in the separately pinned Git source. A near-miss dual remains valid evidence for a ceiling above the attempted threshold if its exact recomputed value is used.

From the parent directory, select the frozen ZIP explicitly:

```sh
python3 -B -u verify_envelope.py verify --work /private/tmp/levine-wings-20261126 \
  --bundle envelopes/08d08c14d12341b0be05d2c2979381cceb3a0fab315df41b8bee0a7c9f7d48d2.zip
```

Here the source manifest has 925 selected witnesses. Its signed ceiling is \(88448310950133/140737488355328\) under the dense chart on \(8500/10000\le M\le8650/10000\) and \(1/2\le p\le1\). Each conditional estimate assumes \(S>1571/2500\) and contributes the larger of its recomputed upper bound and \(1571/2500\). Only the fresh numerical verifier writes a `.verified.json` file. The snapshot and geometry checks alone establish no new bound on the original game.
