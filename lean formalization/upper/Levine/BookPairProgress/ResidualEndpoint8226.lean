import Levine.BookPairProgress.EndpointChecks
import Levine.BookPairProgress.ResidualTree8226

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search_with covered8226 (ledger8226, ranks8226, root8226)

end Levine.BookPair.PriceChecks
