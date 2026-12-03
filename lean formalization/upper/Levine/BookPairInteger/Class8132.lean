import Levine.BookPairClassNumbers.Part066
import Levine.BookPairPriceData.Part066

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 160000000
set_option maxRecDepth 65536

private theorem w0 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 0=true := by decide +kernel

private theorem w1 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 1=true := by decide +kernel

private theorem w2 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 2=true := by decide +kernel

private theorem w3 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 3=true := by decide +kernel

private theorem w4 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 4=true := by decide +kernel

private theorem w5 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 5=true := by decide +kernel

private theorem w6 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 6=true := by decide +kernel

private theorem w7 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 7=true := by decide +kernel

private theorem w8 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 8=true := by decide +kernel

private theorem w9 : Projected.window 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 9=true := by decide +kernel

theorem classes8132 : Projected.batch 10 1 ClassNumbers.base8132 PriceData.ledger8132 96 0 10=true :=
  (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow (Projected.grow rfl w0) w1) w2) w3) w4) w5) w6) w7) w8) w9)

end Levine.BookPair.IntegerChecks
