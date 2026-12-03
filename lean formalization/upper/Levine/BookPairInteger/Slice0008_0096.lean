import Levine.BookPairClassNumbers.Part005
import Levine.BookPairPriceData.Part005

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0008_0096 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 96=true := by decide +kernel

private theorem w0008_0097 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 97=true := by decide +kernel

private theorem w0008_0098 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 98=true := by decide +kernel

private theorem w0008_0099 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 99=true := by decide +kernel

private theorem w0008_0100 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 100=true := by decide +kernel

private theorem w0008_0101 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 101=true := by decide +kernel

private theorem w0008_0102 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 102=true := by decide +kernel

private theorem w0008_0103 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 103=true := by decide +kernel

private theorem w0008_0104 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 104=true := by decide +kernel

private theorem w0008_0105 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 105=true := by decide +kernel

private theorem w0008_0106 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 106=true := by decide +kernel

private theorem w0008_0107 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 107=true := by decide +kernel

private theorem w0008_0108 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 108=true := by decide +kernel

private theorem w0008_0109 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 109=true := by decide +kernel

private theorem w0008_0110 : Projected.window 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 110=true := by decide +kernel

theorem batch0008_0096 : Projected.batch 12 0 ClassNumbers.base0008 PriceData.ledger0008 96 96 15=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0008_0096) w0008_0097) w0008_0098) w0008_0099) w0008_0100) w0008_0101) w0008_0102) w0008_0103) w0008_0104) w0008_0105) w0008_0106) w0008_0107) w0008_0108) w0008_0109) w0008_0110)

end Levine.BookPair.IntegerChecks
