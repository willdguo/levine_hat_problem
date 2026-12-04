import Levine.BookPriceWindows.Row0009Part000
import Levine.BookPriceWindows.Row0009Part001
import Levine.BookPriceWindows.Row0009Part002
import Levine.ResidualTransfers.Tree0009
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0009

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 4,226 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 13 0 base ledger 8 0 529 = true :=
  (Projected.append_batch batch0009Part000 (Projected.append_batch batch0009Part001 batch0009Part002))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0009
