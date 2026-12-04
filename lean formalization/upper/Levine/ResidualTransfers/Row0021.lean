import Levine.ResidualTransfers.Check0021
import Levine.BookPairMachineSound
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.ResidualTransfers.Row0021

set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem priced : (catalogue 21).Priced := by
  apply ledger.priced_of_certificate _ (by decide +kernel) coverage
  intro i
  apply Arithmetic.supported_of_windows _ _ 8 182 (by decide) (by decide +kernel) _ i
  intro j
  simpa only [Nat.zero_add] using Machine.window_of_batch (catalogue 21) ledger 12 0 base
    (by decide +kernel) (by decide +kernel) (by decide +kernel) 8 0 182 arithmetic j

end Levine.BookPair.ResidualTransfers.Row0021
