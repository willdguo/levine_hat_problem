import Levine.BookPairPriceData.Part050
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered1402 : ledger1402.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1413 : ledger1413.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1420 : ledger1420.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1425 : ledger1425.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1427 : ledger1427.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
