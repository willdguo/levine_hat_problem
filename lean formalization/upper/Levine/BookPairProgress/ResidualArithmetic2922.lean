import Levine.BookPriceWindows.Row2922Part000
import Levine.BookPriceWindows.Row2922Part001
import Levine.BookPriceWindows.Row2922Part002
import Levine.BookPriceWindows.Row2922Part003
import Levine.BookPriceWindows.Row2922Part004
import Levine.BookPriceWindows.Row2922Part005
import Levine.BookPriceWindows.Row2922Part006
import Levine.BookPriceWindows.Row2922Part007
import Levine.BookPriceWindows.Row2922Part008
import Levine.BookPriceWindows.Row2922Part009
import Levine.BookPriceWindows.Row2922Part010
import Levine.BookPairClassNumbers.Part056
import Levine.BookPairPriceData.Part056
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch2922 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 0 437 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch batch2922Part000 batch2922Part001) (Projected.append_batch batch2922Part002 (Projected.append_batch batch2922Part003 batch2922Part004))) (Projected.append_batch (Projected.append_batch batch2922Part005 (Projected.append_batch batch2922Part006 batch2922Part007)) (Projected.append_batch batch2922Part008 (Projected.append_batch batch2922Part009 batch2922Part010))))

end Levine.BookPair.IntegerChecks
