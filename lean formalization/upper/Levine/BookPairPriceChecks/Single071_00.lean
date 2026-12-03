import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered8180 : ledger8180.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8206 : ledger8206.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8210 : ledger8210.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8218 : ledger8218.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8220 : ledger8220.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8223 : ledger8223.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
