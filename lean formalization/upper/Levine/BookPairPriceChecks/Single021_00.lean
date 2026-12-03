import Levine.BookPairPriceData.Part021
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0112 : ledger0112.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0123 : ledger0123.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
