import Levine.BookPriceWindows.Row0022Part000
import Levine.BookPriceWindows.Row0022Part001
import Levine.ResidualTransfers.Tree0022
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0022

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 6,420 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 0 base ledger 16 0 402 = true :=
  (Projected.append_batch batch0022Part000 batch0022Part001)

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0022
