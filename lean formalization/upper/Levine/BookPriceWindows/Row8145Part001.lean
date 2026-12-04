import Levine.BookPairClassNumbers.Part069
import Levine.BookPairPriceData.Part069
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8145Part001 (Projected, 10, 1, ClassNumbers.base8145, PriceData.ledger8145) 96 42 42

end Levine.BookPair.IntegerChecks
