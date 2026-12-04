import Levine.BookPriceWindows.Row0199Part000
import Levine.BookPriceWindows.Row0199Part001
import Levine.BookPriceWindows.Row0199Part002
import Levine.BookPriceWindows.Row0199Part003
import Levine.BookPriceWindows.Row0199Part004
import Levine.BookPairClassNumbers.Part027
import Levine.BookPairPriceData.Part027
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0199 : Projected.batch 9 0 ClassNumbers.base0199 PriceData.ledger0199 96 0 191 = true :=
  (Projected.append_batch (Projected.append_batch batch0199Part000 batch0199Part001) (Projected.append_batch batch0199Part002 (Projected.append_batch batch0199Part003 batch0199Part004)))

end Levine.BookPair.IntegerChecks
