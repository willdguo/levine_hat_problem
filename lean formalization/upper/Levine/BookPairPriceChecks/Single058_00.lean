import Levine.BookPairPriceData.Part058
import Levine.BookPairPriceImmediate

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered3385 : ledger3385.accepted=true := by decide +kernel

end Levine.BookPair.PriceChecks
