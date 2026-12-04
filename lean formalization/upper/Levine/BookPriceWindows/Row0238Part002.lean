import Levine.BookPairClassNumbers.Part032
import Levine.BookPairPriceData.Part032
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0238Part002 (Projected, 8, 0, ClassNumbers.base0238, PriceData.ledger0238) 96 84 42

end Levine.BookPair.IntegerChecks
