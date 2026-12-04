import Levine.BookPriceWindows.Row0008Part000
import Levine.BookPriceWindows.Row0008Part001
import Levine.BookPriceWindows.Row0008Part002
import Levine.BookPriceWindows.Row0008Part003
import Levine.BookPriceWindows.Row0008Part004
import Levine.BookPriceWindows.Row0008Part005
import Levine.ResidualTransfers.Tree0008
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0008

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 10,647 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 12 0 base ledger 8 0 1331 = true :=
  (Projected.append_batch (Projected.append_batch batch0008Part000 (Projected.append_batch batch0008Part001 batch0008Part002)) (Projected.append_batch batch0008Part003 (Projected.append_batch batch0008Part004 batch0008Part005)))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0008
