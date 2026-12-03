import Levine.BookPairPriceData.Part049
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered1386 : ledger1386.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1389 : ledger1389.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1391 : ledger1391.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1395 : ledger1395.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
