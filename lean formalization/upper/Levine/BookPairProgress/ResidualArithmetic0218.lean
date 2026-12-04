import Levine.BookPairClassNumbers.Part029
import Levine.BookPairPriceData.Part029
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.Windows

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_projected_windows residualBatch0218 (8, 0, ClassNumbers.base0218, PriceData.ledger0218) 96 111

end Levine.BookPair.IntegerChecks
