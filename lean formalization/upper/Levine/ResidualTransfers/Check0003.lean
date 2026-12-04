import Levine.BookPriceWindows.Row0003Part000
import Levine.BookPriceWindows.Row0003Part001
import Levine.BookPriceWindows.Row0003Part002
import Levine.BookPriceWindows.Row0003Part003
import Levine.BookPriceWindows.Row0003Part004
import Levine.ResidualTransfers.Tree0003
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0003

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 16,813 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 0 base ledger 16 0 1051 = true :=
  (Projected.append_batch (Projected.append_batch batch0003Part000 batch0003Part001) (Projected.append_batch batch0003Part002 (Projected.append_batch batch0003Part003 batch0003Part004)))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0003
