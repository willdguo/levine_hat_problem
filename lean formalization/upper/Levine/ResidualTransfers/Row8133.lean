import Levine.BookPairClassModels.Part3
import Levine.ResidualTransfers.Check8133
import Levine.BookPairProjectedSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row8133

set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem priced : (catalogue 8133).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supports_of_paid _ _ 16 5882 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8133) ledger 10 1 base
    ClassNumbers.cap8133 (ClassModels.verified8133).1 (ClassModels.verified8133).2.1
    (ClassModels.verified8133).2.2.1 (ClassModels.verified8133).2.2.2 16 0 5882 arithmetic j

end Levine.BookPair.ResidualTransfers.Row8133
