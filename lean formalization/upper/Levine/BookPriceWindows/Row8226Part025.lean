import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8226Part025 (Projected, 10, 2, ClassNumbers.base8226, PriceData.ledger8226) 96 1050 19

end Levine.BookPair.IntegerChecks
