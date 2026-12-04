import Levine.BookPairClassNumbers.Part011
import Levine.BookPairPriceData.Part011
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0027Part001 (Projected, 10, 0, ClassNumbers.base0027, PriceData.ledger0027) 96 42 42

end Levine.BookPair.IntegerChecks
