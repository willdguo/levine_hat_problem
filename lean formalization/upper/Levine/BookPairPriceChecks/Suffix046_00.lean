import Levine.BookPairPriceData.Part046
import Levine.BookPairPriceProgram
import Levine.BookPairPriceRankData.Part046

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

theorem covered1134 : ledger1134.Certificate :=
  Or.inr ⟨ranks1134,by decide +kernel⟩

theorem covered1216 : ledger1216.Certificate :=
  Or.inr ⟨ranks1216,by decide +kernel⟩

theorem covered1133 : ledger1133.Certificate :=
  Or.inr ⟨ranks1133,by decide +kernel⟩

theorem covered1215 : ledger1215.Certificate :=
  Or.inr ⟨ranks1215,by decide +kernel⟩

theorem covered1146 : ledger1146.Certificate :=
  Or.inr ⟨ranks1146,by decide +kernel⟩

end Levine.BookPair.PriceChecks
