import Levine.BookPairClassModels.Part1
import Levine.ResidualTransfers.Check0035
import Levine.BookPairProjectedSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row0035

set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem priced : (catalogue 35).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supports_of_paid _ _ 16 663 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 35) ledger 11 0 base
    ClassNumbers.cap0035 (ClassModels.verified0035).1 (ClassModels.verified0035).2.1
    (ClassModels.verified0035).2.2.1 (ClassModels.verified0035).2.2.2 16 0 663 arithmetic j

end Levine.BookPair.ResidualTransfers.Row0035
