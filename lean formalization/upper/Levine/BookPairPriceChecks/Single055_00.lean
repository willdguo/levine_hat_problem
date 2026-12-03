import Levine.BookPairPriceData.Part055
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered2456 : ledger2456.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2487 : ledger2487.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2680 : ledger2680.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2883 : ledger2883.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
