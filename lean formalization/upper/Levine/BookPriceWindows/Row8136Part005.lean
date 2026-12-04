import Levine.BookPairClassNumbers.Part068
import Levine.BookPairPriceData.Part068
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8136Part005 (Projected, 9, 1, ClassNumbers.base8136, PriceData.ledger8136) 96 210 42

end Levine.BookPair.IntegerChecks
