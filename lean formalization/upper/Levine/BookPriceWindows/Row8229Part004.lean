import Levine.BookPairClassNumbers.Part076
import Levine.BookPairPriceData.Part076
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8229Part004 (Projected, 9, 2, ClassNumbers.base8229, PriceData.ledger8229) 96 168 42

end Levine.BookPair.IntegerChecks
