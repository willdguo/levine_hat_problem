import Levine.BookPairPriceData.Part054
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered2434 : ledger2434.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2454 : ledger2454.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
