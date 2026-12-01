Run from the repository root using Python 3.11 or the archived verification runtime. Recreate the pinned sources and profiles with the neighboring `wings/replay_wings.py setup --work <workdir>` and then run
```sh
python3 -B -u CAMPAIGN_035_20261026/ROUTES/AFFINE_CONTINUATION_20261126/matched/stronger/run_slab.py --work <workdir>
```
The default common slab is \([8550,8556]/10000\). `--left`, `--right`, and `--archive` can select other slabs whose covering cells use unsplit historical native duals. The outputs store the full coefficient interval from the historical key for numerical tests and the requested common slab for analytic tests. The actual replay threshold is identical in the premise and objective.

The per-slab `inputs.json` pins the archive and all current driver dependencies. Each truncated hash filename contains a single accepted leaf linked to those inputs, with its exact rational upper bound. A discovered dual also gets a compressed `.dual.json.gz` companion. `progress.json` lists the completed leaves and unresolved original keys, and `complete.json` requires full closed density coverage. To replay every accepted leaf from source using the recorded duals, run the same command with `--fresh`. This checks the mathematics again, independently of the success flags.
