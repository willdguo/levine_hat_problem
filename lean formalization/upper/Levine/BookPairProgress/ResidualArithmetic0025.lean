import Levine.BookPriceWindows.Row0025Part000
import Levine.BookPriceWindows.Row0025Part001
import Levine.BookPairNumbers.Part011
import Levine.BookPairPriceData.Part011

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch0025 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 84 = true :=
  (Machine.append_batch batch0025Part000 batch0025Part001)

end Levine.BookPair.IntegerChecks
