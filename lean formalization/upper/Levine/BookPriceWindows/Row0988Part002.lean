import Levine.BookPairClassNumbers.Part042
import Levine.BookPairPriceData.Part042
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0988Part002 (Projected, 9, 0, ClassNumbers.base0988, PriceData.ledger0988) 96 84 42

end Levine.BookPair.IntegerChecks
