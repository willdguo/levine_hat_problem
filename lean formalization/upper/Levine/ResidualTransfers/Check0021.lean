import Levine.ResidualTransfers.Data0021
import Levine.ResidualTransfers.Windows
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0021

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 1,450 numerical tickets is checked in a bounded window.
check_price_windows arithmetic (12, 0, base, ledger) 8 182

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search coverage (ledger, ranks)

end Levine.BookPair.ResidualTransfers.Row0021
