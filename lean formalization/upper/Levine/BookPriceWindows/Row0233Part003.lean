import Levine.BookPairClassNumbers.Part031
import Levine.BookPairPriceData.Part031
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0233Part003 (Projected, 9, 0, ClassNumbers.base0233, PriceData.ledger0233) 96 126 38

end Levine.BookPair.IntegerChecks
