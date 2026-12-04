import Levine.BookPriceWindows.Row0238Part000
import Levine.BookPriceWindows.Row0238Part001
import Levine.BookPriceWindows.Row0238Part002
import Levine.BookPriceWindows.Row0238Part003
import Levine.BookPairClassNumbers.Part032
import Levine.BookPairPriceData.Part032
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0238 : Projected.batch 8 0 ClassNumbers.base0238 PriceData.ledger0238 96 0 137 = true :=
  (Projected.append_batch (Projected.append_batch batch0238Part000 batch0238Part001) (Projected.append_batch batch0238Part002 batch0238Part003))

end Levine.BookPair.IntegerChecks
