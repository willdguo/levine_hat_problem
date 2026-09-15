# Comparison finite evidence plan v1

Status: candidate finite check. Family: `NINE-SEED-EXTENSION-001` v1 exact comparison. Supports only `AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_v2.md`.

The concrete concern is complete binding of all nine literal seed domains and all final-class certificate entries to both inspected mathematical sources, exact output files, and execution records. Mathematical coverage and score correctness remain separate paper arguments; matching totals alone is insufficient.

Run the new `run_check_certificates_v1.py` once. It launches only the new `check_certificates_v1.py`, which reads the comparison assignment and its thirty-eight explicitly hashed inputs. No historical binary or historical plan is read or executed, and no original search is repeated. The script verifies hashes, literal seed orientation and renaming, exact terminal records, recorded successful returns, and each of the \(153\) paired final-class entries using two exact inclusion-exclusion expressions. Historical binary and plan hashes are treated only as reported provenance, never inspected inputs.

Runtime: fewer than \(10^4\) exact summands, each with at most a few hundred bits; under \(1\) MiB input payload plus ordinary Python runtime. Expected wall time is below one second. The runner enforces a real \(10\)-second external subprocess timeout, closes stdin with `DEVNULL`, kills and waits after a timeout, and stores exclusive new output and run logs. Timeout or any nonzero exit is inconclusive or failure, never a successful check. No process is spawned by the checker itself. There is no compilation.

Source: `EVIDENCE/NINE_SEED_COMPARE_v2/check_certificates_v1.py`. Runner: `EVIDENCE/NINE_SEED_COMPARE_v2/run_check_certificates_v1.py`. Outputs: `EVIDENCE/NINE_SEED_COMPARE_v2/check_certificates_v1.output.log` and `EVIDENCE/NINE_SEED_COMPARE_v2/check_certificates_v1.run.log`. Existing paths are never overwritten.
