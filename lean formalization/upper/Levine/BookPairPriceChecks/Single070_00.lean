import Levine.BookPairPriceData.Part070
import Levine.BookPairPriceProgram

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered8151 : ledger8151.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8152 : ledger8152.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8154 : ledger8154.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8155 : ledger8155.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8156 : ledger8156.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8157 : ledger8157.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8158 : ledger8158.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8163 : ledger8163.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8166 : ledger8166.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8167 : ledger8167.Certificate :=
  Or.inl (by decide +kernel)

theorem covered8170 : ledger8170.Certificate :=
  Or.inl (by decide +kernel)

end Levine.BookPair.PriceChecks
