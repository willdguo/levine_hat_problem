import Levine.BookPairProgress.EndpointChecks
import Levine.BookPairProgress.ResidualTree0027

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

check_book_search_with covered0027 (ledger0027, ranks0027, root0027)

end Levine.BookPair.PriceChecks
