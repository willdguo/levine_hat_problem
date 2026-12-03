import Levine.BookPairPriceData.Part027
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0204 : ledger0204.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0205 : ledger0205.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
