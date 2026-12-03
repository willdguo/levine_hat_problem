import Levine.BookPairPriceData.Part051
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered1433 : ledger1433.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1435 : ledger1435.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1437 : ledger1437.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1441 : ledger1441.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1442 : ledger1442.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1444 : ledger1444.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1448 : ledger1448.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1449 : ledger1449.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1454 : ledger1454.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1462 : ledger1462.Certificate :=
  Or.inl (by decide +kernel)

theorem covered1465 : ledger1465.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
