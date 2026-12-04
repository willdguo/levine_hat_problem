import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceRankData.Part071
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered8221 (ledger8221, ranks8221)

end Levine.BookPair.PriceChecks
