import Levine.BookPairClassModels.Part3
import Levine.ResidualTransfers.Check8228
import Levine.BookPairProjectedSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row8228

set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem priced : (catalogue 8228).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supports_of_paid _ _ 16 1258 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8228) ledger 9 2 base
    ClassNumbers.cap8228 (ClassModels.verified8228).1 (ClassModels.verified8228).2.1
    (ClassModels.verified8228).2.2.1 (ClassModels.verified8228).2.2.2 16 0 1258 arithmetic j

end Levine.BookPair.ResidualTransfers.Row8228
