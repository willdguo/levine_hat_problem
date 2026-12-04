import Levine.BookPriceWindows.Row0098Part000
import Levine.BookPriceWindows.Row0098Part001
import Levine.BookPriceWindows.Row0098Part002
import Levine.BookPriceWindows.Row0098Part003
import Levine.BookPriceWindows.Row0098Part004
import Levine.BookPairClassNumbers.Part020
import Levine.BookPairPriceData.Part020
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0098 : Projected.batch 9 0 ClassNumbers.base0098 PriceData.ledger0098 96 0 184 = true :=
  (Projected.append_batch (Projected.append_batch batch0098Part000 batch0098Part001) (Projected.append_batch batch0098Part002 (Projected.append_batch batch0098Part003 batch0098Part004)))

end Levine.BookPair.IntegerChecks
