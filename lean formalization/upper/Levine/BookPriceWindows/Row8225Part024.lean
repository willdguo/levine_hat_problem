import Levine.BookPairClassNumbers.Part072
import Levine.BookPairPriceData.Part072
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8225Part024 (Projected, 9, 2, ClassNumbers.base8225, PriceData.ledger8225) 96 1008 12

end Levine.BookPair.IntegerChecks
