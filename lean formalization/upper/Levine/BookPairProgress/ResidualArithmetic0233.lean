import Levine.BookPriceWindows.Row0233Part000
import Levine.BookPriceWindows.Row0233Part001
import Levine.BookPriceWindows.Row0233Part002
import Levine.BookPriceWindows.Row0233Part003
import Levine.BookPairClassNumbers.Part031
import Levine.BookPairPriceData.Part031
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0233 : Projected.batch 9 0 ClassNumbers.base0233 PriceData.ledger0233 96 0 164 = true :=
  (Projected.append_batch (Projected.append_batch batch0233Part000 batch0233Part001) (Projected.append_batch batch0233Part002 batch0233Part003))

end Levine.BookPair.IntegerChecks
