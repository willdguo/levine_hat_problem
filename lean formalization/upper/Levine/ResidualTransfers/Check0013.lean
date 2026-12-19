import Levine.ResidualTransfers.Tree0013
import Levine.ResidualTransfers.CachedWindows
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0013

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 3,478 numerical tickets is checked in a bounded window.
check_cached_range arithmetic (9, 0, base, ledger) 16 0 218

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0013
