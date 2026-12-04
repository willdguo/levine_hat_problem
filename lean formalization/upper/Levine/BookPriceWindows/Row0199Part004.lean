import Levine.BookPairClassNumbers.Part027
import Levine.BookPairPriceData.Part027
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0199Part004 (Projected, 9, 0, ClassNumbers.base0199, PriceData.ledger0199) 96 168 23

end Levine.BookPair.IntegerChecks
