import Levine.BookPriceWindows.Row8231Part000
import Levine.BookPriceWindows.Row8231Part001
import Levine.BookPriceWindows.Row8231Part002
import Levine.BookPriceWindows.Row8231Part003
import Levine.BookPriceWindows.Row8231Part004
import Levine.BookPriceWindows.Row8231Part005
import Levine.BookPriceWindows.Row8231Part006
import Levine.BookPairClassNumbers.Part078
import Levine.BookPairPriceData.Part078
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8231 : Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 0 262 = true :=
  (Projected.append_batch (Projected.append_batch batch8231Part000 (Projected.append_batch batch8231Part001 batch8231Part002)) (Projected.append_batch (Projected.append_batch batch8231Part003 batch8231Part004) (Projected.append_batch batch8231Part005 batch8231Part006)))

end Levine.BookPair.IntegerChecks
