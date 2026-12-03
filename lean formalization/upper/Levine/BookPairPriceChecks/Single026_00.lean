import Levine.BookPairPriceData.Part026
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered0179 : ledger0179.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0180 : ledger0180.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0181 : ledger0181.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0182 : ledger0182.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0184 : ledger0184.Certificate :=
  Or.inl (by decide +kernel)

theorem covered0187 : ledger0187.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
