# Pre-execution plan — independent reconstruction search v1

Status: prepared; NOT authorized and NOT executed on creation. Mathematical inputs are exactly the three files and hashes in `AUDITS/NINE_SEED_EXTENSION_v1/RECON_INPUT_MANIFEST_v1.md`. Source repeats those hashes and the runner records the actual file hashes before execution.

New mathematical source: `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v1.cpp`.

New runner: `EVIDENCE/NINE_SEED_RECON_v1/run_recon_search_v1.sh`.

Requested first run: compile the new source, then explore the M1 extension space for at most 120 seconds of internal search time. This is a feasibility attempt and may be incomplete; it is not a predeclared proof. No mathematical source is imported. The execution tool must impose an additional external limit of 180 seconds on the complete runner. Expected compilation time is under ten seconds; expected search time is 120 seconds unless it completes sooner. Work is finite canonical extension traversal, exact enumeration of class-bit assignments for reached partial partitions, and integer completion accounting, all stopped by the internal deadline. No more than 2^22 assignments are evaluated by one bound call; time is checked every 4096 assignments. Completion accounting after stopping explores no mathematical leaves, only the bounded 24-by-9 recurrence.

Output paths, each required absent before execution and thereafter immutable:

- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v1` (compiled executable).
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v1.compile.log` (compiler stdout/stderr).
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v1.M1.log` (bounded mathematical output).
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v1.run.log` (input/source hashes, execution status, output hashes and timestamps).

Exit 0 means this program discharged all counted M1 completions; exit 5 means unfinished, exit 4 means an unproved leaf was reached, and exit 3 means failed accounting. A leaf below the partial-frustration pruning threshold at full depth is a score-bound failure for that literal extension; its interpretation still requires independent exact verification. No exit status promotes a theorem. Other seeds are not run in this packet.

Before this runner executes, send source/runner/plan paths and exact hashes to root for operational advance registration, and await explicit authorization. Root must not provide mathematical help. No inline-stdin mathematical run or unregistered compile is permitted.
