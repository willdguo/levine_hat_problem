import Levine.BookPairClassNumbers.Part022
import Levine.BookPairPriceData.Part022
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0130Part004 (Projected, 9, 0, ClassNumbers.base0130, PriceData.ledger0130) 96 168 21

end Levine.BookPair.IntegerChecks
