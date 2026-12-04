import Levine.BookPairClassNumbers.Part030
import Levine.BookPairPriceData.Part030
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0219Part004 (Projected, 9, 0, ClassNumbers.base0219, PriceData.ledger0219) 96 168 30

end Levine.BookPair.IntegerChecks
