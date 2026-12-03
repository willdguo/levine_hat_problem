import Levine.BookPairPriceData.Part068
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered8134 : ledger8134.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8135 : ledger8135.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
