import Levine.GraphBatchCoverage

/-! Run with `lake env lean --run handoff/GraphQueue.lean`. Print the
archive keys in the exact order used by `GraphBatch.pending_iff`.
The option `--earlier` selects the separate replay list for ranks 4–6.
Rank three uses its own proof index. -/
open Levine.GraphBatch

def main (args : List String) : IO Unit := do
  let old ← match args with
    | [] => pure false
    | ["--earlier"] => pure true
    | _ => throw (IO.userError "usage: GraphQueue.lean [--earlier]")
  for r in [4, 5, 6] do
    for k in requestedKeys old r do
      IO.println s!"{r}/{k}"
