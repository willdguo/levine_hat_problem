import Levine.BookPriceWindows.Row0130Part000
import Levine.BookPriceWindows.Row0130Part001
import Levine.BookPriceWindows.Row0130Part002
import Levine.BookPriceWindows.Row0130Part003
import Levine.BookPriceWindows.Row0130Part004
import Levine.BookPairClassNumbers.Part022
import Levine.BookPairPriceData.Part022
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0130 : Projected.batch 9 0 ClassNumbers.base0130 PriceData.ledger0130 96 0 189 = true :=
  (Projected.append_batch (Projected.append_batch batch0130Part000 batch0130Part001) (Projected.append_batch batch0130Part002 (Projected.append_batch batch0130Part003 batch0130Part004)))

end Levine.BookPair.IntegerChecks
