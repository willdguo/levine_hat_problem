import Levine.BookPriceWindows.Row0219Part000
import Levine.BookPriceWindows.Row0219Part001
import Levine.BookPriceWindows.Row0219Part002
import Levine.BookPriceWindows.Row0219Part003
import Levine.BookPriceWindows.Row0219Part004
import Levine.BookPairClassNumbers.Part030
import Levine.BookPairPriceData.Part030
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0219 : Projected.batch 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 0 198 = true :=
  (Projected.append_batch (Projected.append_batch batch0219Part000 batch0219Part001) (Projected.append_batch batch0219Part002 (Projected.append_batch batch0219Part003 batch0219Part004)))

end Levine.BookPair.IntegerChecks
