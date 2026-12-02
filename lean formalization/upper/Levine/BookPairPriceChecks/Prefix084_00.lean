import Levine.BookPairPriceData.Part084
import Levine.BookPairPriceProgram
import Levine.BookPairPriceRankData.Part084

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered8325 : ledger8325.Certificate :=
  Or.inr ⟨ranks8325,by decide +kernel⟩

theorem covered8336 : ledger8336.Certificate :=
  Or.inr ⟨ranks8336,by decide +kernel⟩

theorem covered8344 : ledger8344.Certificate :=
  Or.inr ⟨ranks8344,by decide +kernel⟩

theorem covered8339 : ledger8339.Certificate :=
  Or.inr ⟨ranks8339,by decide +kernel⟩

theorem covered8324 : ledger8324.Certificate :=
  Or.inr ⟨ranks8324,by decide +kernel⟩

theorem covered8334 : ledger8334.Certificate :=
  Or.inr ⟨ranks8334,by decide +kernel⟩

theorem covered8328 : ledger8328.Certificate :=
  Or.inr ⟨ranks8328,by decide +kernel⟩

theorem covered8346 : ledger8346.Certificate :=
  Or.inr ⟨ranks8346,by decide +kernel⟩

end Levine.BookPair.PriceChecks
