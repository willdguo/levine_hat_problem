import Levine.BookPairClassNumbers.Part080
import Levine.BookPairPriceData.Part080

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8243_0096 : Projected.window 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 96=true := by decide +kernel

private theorem w8243_0097 : Projected.window 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 97=true := by decide +kernel

private theorem w8243_0098 : Projected.window 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 98=true := by decide +kernel

private theorem w8243_0099 : Projected.window 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 99=true := by decide +kernel

theorem batch8243_0096 : Projected.batch 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 96 4=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w8243_0096) w8243_0097) w8243_0098) w8243_0099)

end Levine.BookPair.IntegerChecks
