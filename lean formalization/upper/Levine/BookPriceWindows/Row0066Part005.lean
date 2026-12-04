import Levine.BookPairClassNumbers.Part017
import Levine.BookPairPriceData.Part017
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0066Part005 (Projected, 9, 0, ClassNumbers.base0066, PriceData.ledger0066) 96 210 11

end Levine.BookPair.IntegerChecks
