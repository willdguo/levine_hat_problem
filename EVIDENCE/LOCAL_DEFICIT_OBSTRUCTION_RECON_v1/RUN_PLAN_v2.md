# Preregisterable independent reconstruction plan v2

Version 1 is preserved without execution. Parent review requested an administrative correction: the generated reconstruction's authoritative status is candidate, pending the complete audit cadence. This version changes that status and associated provenance wording and uses distinct v2 evidence output names. The mathematical enumeration, fixed partition, assertions, runtime and timeout are unchanged. The intended final argument still goes to `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v1.md`, which has not yet been created.

Purpose: prove the numerical and hypothesis claims about exactly the fixed partition in `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md`, using independently authored literal token summation. This is a finite singleton verification, not a search, a classification, or a theorem-strength claim about other partitions.

The only supplied mathematical inputs were read before source authoring and are bound in `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md`. Candidate proof and evidence were not read. No promoted dependencies are used. Neither source nor runner reads external mathematical data.

## Planned execution

- Named mathematical source: `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruct_direct_v2.py`.
- Named administrative timeout runner: `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/run_reconstruct_v2.py`.
- Invocation after parent review and registration only: `python3 EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/run_reconstruct_v2.py` from the workspace root.
- Expected runtime: less than two seconds on an ordinary desktop; the conservative timeout is twenty seconds.
- Expected memory: less than fifty MB; there are 1,024 state/domain pairs with sixteen integer row scores each.
- Source enumeration: all e=0,...,63; all original rows x=0,...,15; for each of fifteen nonzero z, every a=1,...,15 satisfying parity(a&z)=0 and b=0,1. Also evaluate every global token for each e,x. No row or class symmetry reduction occurs. The same e_c is used in every occurrence and every restriction.
- A self-contained linear algebra argument explains why all sixteen global rows give all eight local linear functionals twice and why averaging over the six original bits gives the literal local score even when a class is absent.
- Expected fixed-contract output: the specified fifteen rational local scores, sum 75, total deficit 15/32, global score 335/32, six classes, all separated, fifteen nonsharp restrictions. The source obtains these by direct addition before asserting agreement; it neither imports nor adapts an existing proof or certificate.

## Named outputs and failure behavior

- `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_rows_v2.json`: all original row scores for all assignments and domains, exact restricted token lists, maxima and rational results.
- `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_maxima_table_v2.md`: all 64 states of all fifteen local maxima and the global maximum, plus integer column sums.
- `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v1.md`: the complete independent argument, actual restrictions, full maxima table, all required hypotheses and rational consequences, with explicit auxiliary/original-target distinction and no verdict on an unseen proof.
- `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_run_v2.log`: captured source stdout/stderr, including any failure trace.
- `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_execution_v2.json`: source/runner/plan byte hashes, invocation, timeout, timing and exit status.

Any assertion failure or timeout is a failed execution to report, not grounds for silently changing the claim, source, plan, or fixed partition. Source modification would require a newly reviewed and registered version before another mathematical execution. Administrative file reads/writes and SHA256 hashing do not constitute mathematical execution.

The source and runner must remain unexecuted until root explicitly reviews and registers this exact plan and source. No inline mathematical execution is authorized by this plan.
