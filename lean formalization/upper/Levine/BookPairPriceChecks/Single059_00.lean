import Levine.BookPairPriceData.Part059
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered3774 : ledger3774.Certificate :=
  Or.inl (by decide +kernel)

theorem covered4770 : ledger4770.Certificate :=
  Or.inl (by decide +kernel)

theorem covered4864 : ledger4864.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
