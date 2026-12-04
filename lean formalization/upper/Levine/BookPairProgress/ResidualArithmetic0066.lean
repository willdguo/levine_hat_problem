import Levine.BookPriceWindows.Row0066Part000
import Levine.BookPriceWindows.Row0066Part001
import Levine.BookPriceWindows.Row0066Part002
import Levine.BookPriceWindows.Row0066Part003
import Levine.BookPriceWindows.Row0066Part004
import Levine.BookPriceWindows.Row0066Part005
import Levine.BookPairClassNumbers.Part017
import Levine.BookPairPriceData.Part017
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0066 : Projected.batch 9 0 ClassNumbers.base0066 PriceData.ledger0066 96 0 221 = true :=
  (Projected.append_batch (Projected.append_batch batch0066Part000 (Projected.append_batch batch0066Part001 batch0066Part002)) (Projected.append_batch batch0066Part003 (Projected.append_batch batch0066Part004 batch0066Part005)))

end Levine.BookPair.IntegerChecks
