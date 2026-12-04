import Levine.BookPairClassNumbers.Part024
import Levine.BookPairPriceData.Part024
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0150Part003 (Projected, 9, 0, ClassNumbers.base0150, PriceData.ledger0150) 96 126 42

end Levine.BookPair.IntegerChecks
