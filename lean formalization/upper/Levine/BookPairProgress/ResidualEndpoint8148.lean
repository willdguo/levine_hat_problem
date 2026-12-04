import Levine.BookPairPriceData.Part070
import Levine.BookPairProgress.EndpointChecks
import Levine.BookPairProgress.ResidualRanks

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search covered8148 (ledger8148, ranks8148)

end Levine.BookPair.PriceChecks
