import Levine.BookPairPriceData.Part053
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered2010 : ledger2010.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2070 : ledger2070.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2103 : ledger2103.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2106 : ledger2106.Certificate :=
  Or.inl (by decide +kernel)

theorem covered2135 : ledger2135.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
