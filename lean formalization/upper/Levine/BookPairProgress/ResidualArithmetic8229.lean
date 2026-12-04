import Levine.BookPriceWindows.Row8229Part000
import Levine.BookPriceWindows.Row8229Part001
import Levine.BookPriceWindows.Row8229Part002
import Levine.BookPriceWindows.Row8229Part003
import Levine.BookPriceWindows.Row8229Part004
import Levine.BookPriceWindows.Row8229Part005
import Levine.BookPairClassNumbers.Part076
import Levine.BookPairPriceData.Part076
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8229 : Projected.batch 9 2 ClassNumbers.base8229 PriceData.ledger8229 96 0 242 = true :=
  (Projected.append_batch (Projected.append_batch batch8229Part000 (Projected.append_batch batch8229Part001 batch8229Part002)) (Projected.append_batch batch8229Part003 (Projected.append_batch batch8229Part004 batch8229Part005)))

end Levine.BookPair.IntegerChecks
