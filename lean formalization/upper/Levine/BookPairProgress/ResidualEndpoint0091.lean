import Levine.BookPairPriceData.Part019
import Levine.BookPairPriceRankData.Part019
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered0091 (ledger0091, ranks0091)

end Levine.BookPair.PriceChecks
