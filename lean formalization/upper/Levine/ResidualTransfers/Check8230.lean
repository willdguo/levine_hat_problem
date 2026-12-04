import Levine.BookPriceWindows.Row8230Part000
import Levine.BookPriceWindows.Row8230Part001
import Levine.BookPriceWindows.Row8230Part002
import Levine.BookPriceWindows.Row8230Part003
import Levine.BookPriceWindows.Row8230Part004
import Levine.BookPriceWindows.Row8230Part005
import Levine.ResidualTransfers.Tree8230
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8230

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 20,784 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 2 base ledger 16 0 1299 = true :=
  (Projected.append_batch (Projected.append_batch batch8230Part000 (Projected.append_batch batch8230Part001 batch8230Part002)) (Projected.append_batch batch8230Part003 (Projected.append_batch batch8230Part004 batch8230Part005)))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8230
