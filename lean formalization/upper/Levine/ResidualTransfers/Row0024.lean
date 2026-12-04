import Levine.ResidualTransfers.Check0024
import Levine.BookPairProjectedSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row0024

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem model : Projected.Bounded (catalogue 24) cap := by
  apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel

theorem priced : (catalogue 24).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supports_of_paid _ _ 16 2480 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 24) ledger 9 0 base
    cap (by decide +kernel) (by decide +kernel) (by decide +kernel) model 16 0 2480 arithmetic j

end Levine.BookPair.ResidualTransfers.Row0024
