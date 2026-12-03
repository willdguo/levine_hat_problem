import Levine.BookPairClassNumbers.Part013
import Levine.BookPairPriceData.Part013

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0032_0480 : Projected.window 10 0 ClassNumbers.base0032 PriceData.ledger0032 96 480=true := by decide +kernel

private theorem w0032_0481 : Projected.window 10 0 ClassNumbers.base0032 PriceData.ledger0032 96 481=true := by decide +kernel

private theorem w0032_0482 : Projected.window 10 0 ClassNumbers.base0032 PriceData.ledger0032 96 482=true := by decide +kernel

private theorem w0032_0483 : Projected.window 10 0 ClassNumbers.base0032 PriceData.ledger0032 96 483=true := by decide +kernel

theorem batch0032_0480 : Projected.batch 10 0 ClassNumbers.base0032 PriceData.ledger0032 96 480 4=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0032_0480) w0032_0481) w0032_0482) w0032_0483)

end Levine.BookPair.IntegerChecks
