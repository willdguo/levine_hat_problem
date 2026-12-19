import Levine.ResidualTransfers.Data0043
import Levine.ResidualTransfers.CachedWindows
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0043

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 2,034 numerical tickets is checked in a bounded window.
check_cached_range arithmetic (12, 0, base, ledger) 8 0 255

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search coverage (ledger, ranks)

end Levine.BookPair.ResidualTransfers.Row0043
