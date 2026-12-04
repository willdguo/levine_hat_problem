import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered0026 (ledger0026, ranks0026)

end Levine.BookPair.PriceChecks
