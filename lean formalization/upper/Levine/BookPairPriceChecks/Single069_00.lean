import Levine.BookPairPriceData.Part069
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered8137 : ledger8137.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8139 : ledger8139.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8141 : ledger8141.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8142 : ledger8142.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8144 : ledger8144.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
