import Levine.BookPairPriceData.Part062
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered6225 : ledger6225.Certificate :=
  Or.inl (by decide +kernel)

theorem covered7057 : ledger7057.Certificate :=
  Or.inl (by decide +kernel)

theorem covered7063 : ledger7063.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
