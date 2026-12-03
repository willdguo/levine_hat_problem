import Levine.BookPairClassNumbers.Part030
import Levine.BookPairPriceData.Part030

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0219_0192 : Projected.window 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 192=true := by decide +kernel

private theorem w0219_0193 : Projected.window 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 193=true := by decide +kernel

private theorem w0219_0194 : Projected.window 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 194=true := by decide +kernel

private theorem w0219_0195 : Projected.window 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 195=true := by decide +kernel

private theorem w0219_0196 : Projected.window 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 196=true := by decide +kernel

private theorem w0219_0197 : Projected.window 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 197=true := by decide +kernel

theorem batch0219_0192 : Projected.batch 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 192 6=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0219_0192) w0219_0193) w0219_0194) w0219_0195) w0219_0196) w0219_0197)

end Levine.BookPair.IntegerChecks
