import Levine.BookPriceWindows.Row0041Part000
import Levine.BookPriceWindows.Row0041Part001
import Levine.BookPriceWindows.Row0041Part002
import Levine.ResidualTransfers.Tree0041
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0041

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 10,631 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 11 0 base ledger 16 0 665 = true :=
  (Projected.append_batch batch0041Part000 (Projected.append_batch batch0041Part001 batch0041Part002))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0041
