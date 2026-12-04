import Levine.BookPairProgress.CurrentCases
import Levine.BookPairProgress.ResidualPricesExistingArithmetic
import Levine.BookPairProgress.ResidualPricesNewArithmetic
import Levine.ResidualTransfers.Complete

namespace Levine.BookPair.Verified

set_option maxRecDepth 65536
set_option maxHeartbeats 0

/-- Every open diagram appears in one of the three lists of checked
prices. The lists use the original indices in the 8,371-row catalogue. -/
private theorem coverage :
    currentDiagrams.all (fun j => decide (j ∈ (ResidualPricesExistingArithmetic.rows ++
      ResidualPricesNewArithmetic.rows) ++ ResidualTransfers.rows)) = true := by
  decide +kernel

theorem all_current_diagrams (j : Fin 8371) (hj : j ∈ currentDiagrams) :
    (catalogue j).Low ∨ (catalogue j).Priced := by
  apply Or.inr
  apply ((ResidualPricesExistingArithmetic.prices.append
    ResidualPricesNewArithmetic.prices).append ResidualTransfers.prices).atIndex
  exact of_decide_eq_true (List.all_eq_true.mp coverage j hj)

end Levine.BookPair.Verified
