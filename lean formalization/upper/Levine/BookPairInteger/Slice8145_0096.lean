import Levine.BookPairNumbers.Part069
import Levine.BookPairPriceData.Part069

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8145_0096 : Machine.window 10 1 Numbers.base8145 PriceData.ledger8145 96 96=true := by decide +kernel

theorem batch8145_0096 : Machine.batch 10 1 Numbers.base8145 PriceData.ledger8145 96 96 1=true :=
  (Machine.grow rfl w8145_0096)

end Levine.BookPair.IntegerChecks
