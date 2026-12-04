import Levine.BookPriceWindows.Row8145Part000
import Levine.BookPriceWindows.Row8145Part001
import Levine.BookPriceWindows.Row8145Part002
import Levine.BookPairClassNumbers.Part069
import Levine.BookPairPriceData.Part069
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8145 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 0 97 = true :=
  (Projected.append_batch batch8145Part000 (Projected.append_batch batch8145Part001 batch8145Part002))

end Levine.BookPair.IntegerChecks
