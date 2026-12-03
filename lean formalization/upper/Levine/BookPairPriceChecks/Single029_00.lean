import Levine.BookPairPriceData.Part029
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0216 : ledger0216.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0217 : ledger0217.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
