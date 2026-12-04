import Levine.ResidualTransfers.Data0038
import Levine.ResidualTransfers.Windows
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0038

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 990 numerical tickets is checked in a bounded window.
check_price_windows arithmetic (10, 0, base, ledger) 16 62

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search coverage (ledger, ranks)

end Levine.BookPair.ResidualTransfers.Row0038
