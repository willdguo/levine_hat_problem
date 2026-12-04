import Levine.BookPriceWindows.Row0150Part000
import Levine.BookPriceWindows.Row0150Part001
import Levine.BookPriceWindows.Row0150Part002
import Levine.BookPriceWindows.Row0150Part003
import Levine.BookPriceWindows.Row0150Part004
import Levine.BookPairClassNumbers.Part024
import Levine.BookPairPriceData.Part024
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0150 : Projected.batch 9 0 ClassNumbers.base0150 PriceData.ledger0150 96 0 181 = true :=
  (Projected.append_batch (Projected.append_batch batch0150Part000 batch0150Part001) (Projected.append_batch batch0150Part002 (Projected.append_batch batch0150Part003 batch0150Part004)))

end Levine.BookPair.IntegerChecks
