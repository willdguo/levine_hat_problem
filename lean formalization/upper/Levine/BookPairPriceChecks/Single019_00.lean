import Levine.BookPairPriceData.Part019
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0087 : ledger0087.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0088 : ledger0088.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0090 : ledger0090.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0093 : ledger0093.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0095 : ledger0095.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
