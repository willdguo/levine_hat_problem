import Levine.BookPairPriceData.Part052
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered1473 : ledger1473.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1475 : ledger1475.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1476 : ledger1476.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1563 : ledger1563.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1567 : ledger1567.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1585 : ledger1585.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1592 : ledger1592.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1601 : ledger1601.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
