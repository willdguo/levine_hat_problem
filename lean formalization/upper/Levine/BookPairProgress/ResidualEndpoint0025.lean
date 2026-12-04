import Levine.BookPairProgress.EndpointChecks
import Levine.BookPairProgress.ResidualTree0025

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search_with covered0025 (ledger0025, ranks0025, root0025)

end Levine.BookPair.PriceChecks
