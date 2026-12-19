import Levine.BookPairClassNumbers.Part080
import Levine.BookPairPriceData.Part080
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.CachedWindows

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_cached_range batch8243Part002 (10, 2, ClassNumbers.base8243, PriceData.ledger8243) 96 84 16

end Levine.BookPair.IntegerChecks
