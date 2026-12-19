import Levine.ResidualTransfers.Data0014
import Levine.ResidualTransfers.CachedWindows
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0014

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 1,331 numerical tickets is checked in a bounded window.
check_cached_range arithmetic (10, 0, base, ledger) 16 0 84

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search coverage (ledger, ranks)

end Levine.BookPair.ResidualTransfers.Row0014
