import Levine.BookPriceWindows.Row0006Part000
import Levine.BookPriceWindows.Row0006Part001
import Levine.BookPriceWindows.Row0006Part002
import Levine.BookPriceWindows.Row0006Part003
import Levine.ResidualTransfers.Tree0006
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0006

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 14,541 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 0 base ledger 16 0 909 = true :=
  (Projected.append_batch (Projected.append_batch batch0006Part000 batch0006Part001) (Projected.append_batch batch0006Part002 batch0006Part003))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0006
