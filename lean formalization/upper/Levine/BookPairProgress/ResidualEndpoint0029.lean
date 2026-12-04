import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered0029 (ledger0029, ranks0029)

end Levine.BookPair.PriceChecks
