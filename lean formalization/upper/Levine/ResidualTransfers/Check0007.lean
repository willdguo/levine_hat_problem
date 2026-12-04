import Levine.BookPriceWindows.Row0007Part000
import Levine.BookPriceWindows.Row0007Part001
import Levine.ResidualTransfers.Tree0007
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0007

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 5,531 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 11 0 base ledger 16 0 346 = true :=
  (Projected.append_batch batch0007Part000 batch0007Part001)

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0007
