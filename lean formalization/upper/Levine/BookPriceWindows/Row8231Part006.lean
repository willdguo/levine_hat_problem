import Levine.BookPairClassNumbers.Part078
import Levine.BookPairPriceData.Part078
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch8231Part006 (Projected, 9, 2, ClassNumbers.base8231, PriceData.ledger8231) 96 252 10

end Levine.BookPair.IntegerChecks
