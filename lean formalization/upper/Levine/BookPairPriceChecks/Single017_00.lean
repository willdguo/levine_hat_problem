import Levine.BookPairPriceData.Part017
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0063 : ledger0063.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0064 : ledger0064.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0065 : ledger0065.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
