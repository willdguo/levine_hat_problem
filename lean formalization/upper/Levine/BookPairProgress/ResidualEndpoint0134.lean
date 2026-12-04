import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered0134 (ledger0134, ranks0134)

end Levine.BookPair.PriceChecks
