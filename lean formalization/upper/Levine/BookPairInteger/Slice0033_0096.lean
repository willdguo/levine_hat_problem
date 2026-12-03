import Levine.BookPairNumbers.Part014
import Levine.BookPairPriceData.Part014

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0033_0096 : Machine.window 11 0 Numbers.base0033 PriceData.ledger0033 96 96=true := by decide +kernel

theorem batch0033_0096 : Machine.batch 11 0 Numbers.base0033 PriceData.ledger0033 96 96 1=true :=
  (Machine.grow rfl w0033_0096)

end Levine.BookPair.IntegerChecks
