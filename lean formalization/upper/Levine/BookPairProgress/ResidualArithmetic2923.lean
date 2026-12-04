import Levine.BookPriceWindows.Row2923Part000
import Levine.BookPriceWindows.Row2923Part001
import Levine.BookPriceWindows.Row2923Part002
import Levine.BookPriceWindows.Row2923Part003
import Levine.BookPriceWindows.Row2923Part004
import Levine.BookPriceWindows.Row2923Part005
import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch2923 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 251 = true :=
  (Projected.append_batch (Projected.append_batch batch2923Part000 (Projected.append_batch batch2923Part001 batch2923Part002)) (Projected.append_batch batch2923Part003 (Projected.append_batch batch2923Part004 batch2923Part005)))

end Levine.BookPair.IntegerChecks
