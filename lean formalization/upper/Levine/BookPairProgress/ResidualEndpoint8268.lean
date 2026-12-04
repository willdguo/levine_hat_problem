import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered8268 (ledger8268, ranks8268)

end Levine.BookPair.PriceChecks
