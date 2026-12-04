import Levine.BookPriceWindows.Row0004Part000
import Levine.BookPriceWindows.Row0004Part001
import Levine.BookPriceWindows.Row0004Part002
import Levine.BookPriceWindows.Row0004Part003
import Levine.BookPriceWindows.Row0004Part004
import Levine.BookPriceWindows.Row0004Part005
import Levine.BookPriceWindows.Row0004Part006
import Levine.BookPriceWindows.Row0004Part007
import Levine.BookPriceWindows.Row0004Part008
import Levine.BookPriceWindows.Row0004Part009
import Levine.BookPriceWindows.Row0004Part010
import Levine.BookPriceWindows.Row0004Part011
import Levine.BookPriceWindows.Row0004Part012
import Levine.BookPriceWindows.Row0004Part013
import Levine.BookPriceWindows.Row0004Part014
import Levine.BookPriceWindows.Row0004Part015
import Levine.BookPriceWindows.Row0004Part016
import Levine.ResidualTransfers.Tree0004
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0004

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 66,947 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 11 0 base ledger 16 0 4185 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0004Part000 batch0004Part001) (Projected.append_batch batch0004Part002 batch0004Part003)) (Projected.append_batch (Projected.append_batch batch0004Part004 batch0004Part005) (Projected.append_batch batch0004Part006 batch0004Part007))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0004Part008 batch0004Part009) (Projected.append_batch batch0004Part010 batch0004Part011)) (Projected.append_batch (Projected.append_batch batch0004Part012 batch0004Part013) (Projected.append_batch batch0004Part014 (Projected.append_batch batch0004Part015 batch0004Part016)))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0004
