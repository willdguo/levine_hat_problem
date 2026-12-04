import Levine.BookPairClassNumbers.Part080
import Levine.BookPairPriceData.Part080
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8243Part001 (Projected, 10, 2, ClassNumbers.base8243, PriceData.ledger8243) 96 42 42

end Levine.BookPair.IntegerChecks
