import Levine.BookPairNumbers.Part011
import Levine.BookPairPriceData.Part011
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

check_ledger_range batch0025Part001 (Machine, 10, 0, Numbers.base0025, PriceData.ledger0025) 96 42 42

end Levine.BookPair.IntegerChecks
