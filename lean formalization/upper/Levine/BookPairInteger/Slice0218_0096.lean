import Levine.BookPairClassNumbers.Part029
import Levine.BookPairPriceData.Part029

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0218_0096 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 96=true := by decide +kernel

private theorem w0218_0097 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 97=true := by decide +kernel

private theorem w0218_0098 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 98=true := by decide +kernel

private theorem w0218_0099 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 99=true := by decide +kernel

private theorem w0218_0100 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 100=true := by decide +kernel

private theorem w0218_0101 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 101=true := by decide +kernel

private theorem w0218_0102 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 102=true := by decide +kernel

private theorem w0218_0103 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 103=true := by decide +kernel

private theorem w0218_0104 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 104=true := by decide +kernel

private theorem w0218_0105 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 105=true := by decide +kernel

private theorem w0218_0106 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 106=true := by decide +kernel

private theorem w0218_0107 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 107=true := by decide +kernel

private theorem w0218_0108 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 108=true := by decide +kernel

private theorem w0218_0109 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 109=true := by decide +kernel

private theorem w0218_0110 : Projected.window 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 110=true := by decide +kernel

theorem batch0218_0096 : Projected.batch 8 0 ClassNumbers.base0218 PriceData.ledger0218 96 96 15=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0218_0096) w0218_0097) w0218_0098) w0218_0099) w0218_0100) w0218_0101) w0218_0102) w0218_0103) w0218_0104) w0218_0105) w0218_0106) w0218_0107) w0218_0108) w0218_0109) w0218_0110)

end Levine.BookPair.IntegerChecks
