import Levine.BookPriceWindows.Row0027Part000
import Levine.BookPriceWindows.Row0027Part001
import Levine.BookPriceWindows.Row0027Part002
import Levine.BookPairClassNumbers.Part011
import Levine.BookPairPriceData.Part011
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0027 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 0 112 = true :=
  (Projected.append_batch batch0027Part000 (Projected.append_batch batch0027Part001 batch0027Part002))

end Levine.BookPair.IntegerChecks
