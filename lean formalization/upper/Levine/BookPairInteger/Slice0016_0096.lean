import Levine.BookPairClassNumbers.Part008
import Levine.BookPairPriceData.Part008

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0016_0096 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 96=true := by decide +kernel

private theorem w0016_0097 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 97=true := by decide +kernel

private theorem w0016_0098 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 98=true := by decide +kernel

private theorem w0016_0099 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 99=true := by decide +kernel

private theorem w0016_0100 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 100=true := by decide +kernel

private theorem w0016_0101 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 101=true := by decide +kernel

private theorem w0016_0102 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 102=true := by decide +kernel

private theorem w0016_0103 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 103=true := by decide +kernel

private theorem w0016_0104 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 104=true := by decide +kernel

private theorem w0016_0105 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 105=true := by decide +kernel

private theorem w0016_0106 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 106=true := by decide +kernel

private theorem w0016_0107 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 107=true := by decide +kernel

private theorem w0016_0108 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 108=true := by decide +kernel

private theorem w0016_0109 : Projected.window 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 109=true := by decide +kernel

theorem batch0016_0096 : Projected.batch 10 0 ClassNumbers.base0016 PriceData.ledger0016 96 96 14=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0016_0096) w0016_0097) w0016_0098) w0016_0099) w0016_0100) w0016_0101) w0016_0102) w0016_0103) w0016_0104) w0016_0105) w0016_0106) w0016_0107) w0016_0108) w0016_0109)

end Levine.BookPair.IntegerChecks
