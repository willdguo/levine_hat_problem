import Levine.BookPairProgress.CurrentDiagramProof

/-! The older conditional interface uses a list of outstanding diagrams.
Recompute it from the verified lists, now including the final transfer. -/
namespace Levine.BookPair.Verified

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def coveredRows :=
  (ResidualPricesExistingArithmetic.rows ++ ResidualPricesNewArithmetic.rows) ++
    ResidualTransfers.rows

def outstanding := currentDiagrams.filter (fun j => j ∉ coveredRows)

theorem outstanding_count : outstanding.length = 0 := by decide +kernel

theorem outstanding_distinct : outstanding.Nodup := current_diagrams_distinct.filter _

theorem of_outstanding
    (_rest : ∀ j : Fin 8371, j ∈ outstanding → (catalogue j).Low ∨ (catalogue j).Priced)
    (j : Fin 8371) (mem : j ∈ currentDiagrams) : (catalogue j).Low ∨ (catalogue j).Priced := by
  exact all_current_diagrams j mem

end Levine.BookPair.Verified
