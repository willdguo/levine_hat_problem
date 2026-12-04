import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch2923Part003 (Projected, 11, 0, ClassNumbers.base2923, PriceData.ledger2923) 96 126 42

end Levine.BookPair.IntegerChecks
