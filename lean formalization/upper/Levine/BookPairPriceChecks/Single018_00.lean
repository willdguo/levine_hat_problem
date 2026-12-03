import Levine.BookPairPriceData.Part018
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0074 : ledger0074.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0075 : ledger0075.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0077 : ledger0077.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0084 : ledger0084.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
