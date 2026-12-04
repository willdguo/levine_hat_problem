import Levine.BookPriceWindows.Row0211Part000
import Levine.BookPriceWindows.Row0211Part001
import Levine.BookPriceWindows.Row0211Part002
import Levine.BookPriceWindows.Row0211Part003
import Levine.BookPriceWindows.Row0211Part004
import Levine.BookPairClassNumbers.Part028
import Levine.BookPairPriceData.Part028
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0211 : Projected.batch 9 0 ClassNumbers.base0211 PriceData.ledger0211 96 0 189 = true :=
  (Projected.append_batch (Projected.append_batch batch0211Part000 batch0211Part001) (Projected.append_batch batch0211Part002 (Projected.append_batch batch0211Part003 batch0211Part004)))

end Levine.BookPair.IntegerChecks
