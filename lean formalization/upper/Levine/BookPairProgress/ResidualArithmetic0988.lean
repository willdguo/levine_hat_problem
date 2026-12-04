import Levine.BookPriceWindows.Row0988Part000
import Levine.BookPriceWindows.Row0988Part001
import Levine.BookPriceWindows.Row0988Part002
import Levine.BookPriceWindows.Row0988Part003
import Levine.BookPairClassNumbers.Part042
import Levine.BookPairPriceData.Part042
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0988 : Projected.batch 9 0 ClassNumbers.base0988 PriceData.ledger0988 96 0 131 = true :=
  (Projected.append_batch (Projected.append_batch batch0988Part000 batch0988Part001) (Projected.append_batch batch0988Part002 batch0988Part003))

end Levine.BookPair.IntegerChecks
