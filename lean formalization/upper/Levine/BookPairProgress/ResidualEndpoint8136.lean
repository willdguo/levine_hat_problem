import Levine.BookPairProgress.EndpointChecks
import Levine.BookPairProgress.ResidualTree8136

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search_with covered8136 (ledger8136, ranks8136, root8136)

end Levine.BookPair.PriceChecks
