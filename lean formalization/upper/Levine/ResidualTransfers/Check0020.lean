import Levine.ResidualTransfers.Data0020
import Levine.ResidualTransfers.CachedWindows
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0020

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 2,052 numerical tickets is checked in a bounded window.
check_cached_range arithmetic (11, 0, base, ledger) 16 0 129

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search coverage (ledger, ranks)

end Levine.BookPair.ResidualTransfers.Row0020
