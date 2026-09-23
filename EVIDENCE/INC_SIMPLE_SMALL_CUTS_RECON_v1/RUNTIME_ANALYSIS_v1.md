# Reconstruction experiment runtime analysis

Status: **candidate**. Route: `INC_SIMPLE_SMALL_CUTS_RECON_v1`.

Purpose: explore whether the stronger labelling-independent claim counting cuts of size at least \(9\) could prove the contract. This is exploratory evidence only, never an exhaustive proof.

Source: `tail_probe_v1.py`. Runner: `runner_v1.py`. Output: `tail_probe_output_v1.json`. Log: `tail_probe_log_v1.txt`.

At most \(3\cdot 3000\cdot 256\) cut evaluations with Python integer bit counts, plus initial cut-mask generation. Expected seconds. The runner uses an actual subprocess timeout of \(30\) seconds and `stdin=DEVNULL`.
