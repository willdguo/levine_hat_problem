import Levine.BookPairClassNumbers.Part056
import Levine.BookPairPriceData.Part056
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch2922Part005 (Projected, 10, 0, ClassNumbers.base2922, PriceData.ledger2922) 96 210 42

end Levine.BookPair.IntegerChecks
