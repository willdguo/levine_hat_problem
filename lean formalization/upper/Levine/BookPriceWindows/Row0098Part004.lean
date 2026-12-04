import Levine.BookPairClassNumbers.Part020
import Levine.BookPairPriceData.Part020
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0098Part004 (Projected, 9, 0, ClassNumbers.base0098, PriceData.ledger0098) 96 168 16

end Levine.BookPair.IntegerChecks
