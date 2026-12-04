import Levine.BookPairClassModels.Part2
import Levine.ResidualTransfers.Check8131
import Levine.BookPairProjectedSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row8131

set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem priced : (catalogue 8131).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supports_of_paid _ _ 16 5916 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8131) ledger 9 1 base
    ClassNumbers.cap8131 (ClassModels.verified8131).1 (ClassModels.verified8131).2.1
    (ClassModels.verified8131).2.2.1 (ClassModels.verified8131).2.2.2 16 0 5916 arithmetic j

end Levine.BookPair.ResidualTransfers.Row8131
