import Levine.BookPriceWindows.Row8243Part000
import Levine.BookPriceWindows.Row8243Part001
import Levine.BookPriceWindows.Row8243Part002
import Levine.BookPairClassNumbers.Part080
import Levine.BookPairPriceData.Part080
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8243 : Projected.batch 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 0 100 = true :=
  (Projected.append_batch batch8243Part000 (Projected.append_batch batch8243Part001 batch8243Part002))

end Levine.BookPair.IntegerChecks
