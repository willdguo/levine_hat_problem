import Levine.BookPairClassNumbers.Part008
import Levine.BookPairPriceData.Part008

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0018_0096 : Projected.window 10 0 ClassNumbers.base0018 PriceData.ledger0018 96 96=true := by decide +kernel

private theorem w0018_0097 : Projected.window 10 0 ClassNumbers.base0018 PriceData.ledger0018 96 97=true := by decide +kernel

private theorem w0018_0098 : Projected.window 10 0 ClassNumbers.base0018 PriceData.ledger0018 96 98=true := by decide +kernel

private theorem w0018_0099 : Projected.window 10 0 ClassNumbers.base0018 PriceData.ledger0018 96 99=true := by decide +kernel

private theorem w0018_0100 : Projected.window 10 0 ClassNumbers.base0018 PriceData.ledger0018 96 100=true := by decide +kernel

theorem batch0018_0096 : Projected.batch 10 0 ClassNumbers.base0018 PriceData.ledger0018 96 96 5=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0018_0096) w0018_0097) w0018_0098) w0018_0099) w0018_0100)

end Levine.BookPair.IntegerChecks
