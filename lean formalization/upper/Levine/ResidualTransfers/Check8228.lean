import Levine.BookPriceWindows.Row8228Part000
import Levine.BookPriceWindows.Row8228Part001
import Levine.BookPriceWindows.Row8228Part002
import Levine.BookPriceWindows.Row8228Part003
import Levine.BookPriceWindows.Row8228Part004
import Levine.ResidualTransfers.Tree8228
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8228

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 20,116 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 2 base ledger 16 0 1258 = true :=
  (Projected.append_batch (Projected.append_batch batch8228Part000 batch8228Part001) (Projected.append_batch batch8228Part002 (Projected.append_batch batch8228Part003 batch8228Part004)))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8228
