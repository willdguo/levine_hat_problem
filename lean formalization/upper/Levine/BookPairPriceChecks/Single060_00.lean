import Levine.BookPairPriceData.Part060
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered5260 : ledger5260.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
