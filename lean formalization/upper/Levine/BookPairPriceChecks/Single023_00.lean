import Levine.BookPairPriceData.Part023
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0138 : ledger0138.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0141 : ledger0141.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0148 : ledger0148.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
