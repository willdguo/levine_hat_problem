import Levine.BookPairProgress.EndpointChecks
import Levine.BookPairProgress.ResidualTree8225

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search_with covered8225 (ledger8225, ranks8225, root8225)

end Levine.BookPair.PriceChecks
