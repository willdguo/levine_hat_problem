import Levine.BookPairClassNumbers.Part012
import Levine.BookPairPriceData.Part012

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0031_0480 : Projected.window 10 0 ClassNumbers.base0031 PriceData.ledger0031 96 480=true := by decide +kernel

private theorem w0031_0481 : Projected.window 10 0 ClassNumbers.base0031 PriceData.ledger0031 96 481=true := by decide +kernel

private theorem w0031_0482 : Projected.window 10 0 ClassNumbers.base0031 PriceData.ledger0031 96 482=true := by decide +kernel

private theorem w0031_0483 : Projected.window 10 0 ClassNumbers.base0031 PriceData.ledger0031 96 483=true := by decide +kernel

private theorem w0031_0484 : Projected.window 10 0 ClassNumbers.base0031 PriceData.ledger0031 96 484=true := by decide +kernel

theorem batch0031_0480 : Projected.batch 10 0 ClassNumbers.base0031 PriceData.ledger0031 96 480 5=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0031_0480) w0031_0481) w0031_0482) w0031_0483) w0031_0484)

end Levine.BookPair.IntegerChecks
