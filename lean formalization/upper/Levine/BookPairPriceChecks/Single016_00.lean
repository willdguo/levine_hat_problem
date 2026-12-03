import Levine.BookPairPriceData.Part016
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0053 : ledger0053.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0055 : ledger0055.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0057 : ledger0057.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0062 : ledger0062.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
