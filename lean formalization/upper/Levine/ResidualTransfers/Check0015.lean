import Levine.BookPriceWindows.Row0015Part000
import Levine.BookPriceWindows.Row0015Part001
import Levine.BookPriceWindows.Row0015Part002
import Levine.BookPriceWindows.Row0015Part003
import Levine.BookPriceWindows.Row0015Part004
import Levine.BookPriceWindows.Row0015Part005
import Levine.BookPriceWindows.Row0015Part006
import Levine.BookPriceWindows.Row0015Part007
import Levine.BookPriceWindows.Row0015Part008
import Levine.BookPriceWindows.Row0015Part009
import Levine.BookPriceWindows.Row0015Part010
import Levine.BookPriceWindows.Row0015Part011
import Levine.BookPriceWindows.Row0015Part012
import Levine.ResidualTransfers.Tree0015
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0015

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 49,746 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 0 base ledger 16 0 3110 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0015Part000 (Projected.append_batch batch0015Part001 batch0015Part002)) (Projected.append_batch batch0015Part003 (Projected.append_batch batch0015Part004 batch0015Part005))) (Projected.append_batch (Projected.append_batch batch0015Part006 (Projected.append_batch batch0015Part007 batch0015Part008)) (Projected.append_batch (Projected.append_batch batch0015Part009 batch0015Part010) (Projected.append_batch batch0015Part011 batch0015Part012))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0015
