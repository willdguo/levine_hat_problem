import Levine.BookPriceWindows.Row8136Part000
import Levine.BookPriceWindows.Row8136Part001
import Levine.BookPriceWindows.Row8136Part002
import Levine.BookPriceWindows.Row8136Part003
import Levine.BookPriceWindows.Row8136Part004
import Levine.BookPriceWindows.Row8136Part005
import Levine.BookPriceWindows.Row8136Part006
import Levine.BookPairClassNumbers.Part068
import Levine.BookPairPriceData.Part068
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8136 : Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 0 253 = true :=
  (Projected.append_batch (Projected.append_batch batch8136Part000 (Projected.append_batch batch8136Part001 batch8136Part002)) (Projected.append_batch (Projected.append_batch batch8136Part003 batch8136Part004) (Projected.append_batch batch8136Part005 batch8136Part006)))

end Levine.BookPair.IntegerChecks
