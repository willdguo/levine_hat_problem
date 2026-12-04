import Levine.BookPriceWindows.Row0035Part000
import Levine.BookPriceWindows.Row0035Part001
import Levine.BookPriceWindows.Row0035Part002
import Levine.ResidualTransfers.Tree0035
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0035

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 10,601 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 11 0 base ledger 16 0 663 = true :=
  (Projected.append_batch batch0035Part000 (Projected.append_batch batch0035Part001 batch0035Part002))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0035
