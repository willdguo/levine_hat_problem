import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceRankData.Part071
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered8191 (ledger8191, ranks8191)

end Levine.BookPair.PriceChecks
