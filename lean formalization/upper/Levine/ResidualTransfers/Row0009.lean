import Levine.ResidualTransfers.Check0009
import Levine.BookPairProjectedSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row0009

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem model : Projected.Bounded (catalogue 9) cap := by
  apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel

theorem priced : (catalogue 9).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supports_of_paid _ _ 8 529 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 9) ledger 13 0 base
    cap (by decide +kernel) (by decide +kernel) (by decide +kernel) model 8 0 529 arithmetic j

end Levine.BookPair.ResidualTransfers.Row0009
