import Levine.BookPairNumbers.Part066
import Levine.BookPairPriceData.Part066

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8132_0000 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 0=true := by decide +kernel

private theorem w8132_0001 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 1=true := by decide +kernel

private theorem w8132_0002 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 2=true := by decide +kernel

private theorem w8132_0003 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 3=true := by decide +kernel

private theorem w8132_0004 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 4=true := by decide +kernel

private theorem w8132_0005 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 5=true := by decide +kernel

private theorem w8132_0006 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 6=true := by decide +kernel

private theorem w8132_0007 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 7=true := by decide +kernel

private theorem w8132_0008 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 8=true := by decide +kernel

private theorem w8132_0009 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 9=true := by decide +kernel

theorem batch8132_0000 : Machine.batch 10 1 Numbers.base8132 PriceData.ledger8132 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8132_0000) w8132_0001) w8132_0002) w8132_0003) w8132_0004) w8132_0005) w8132_0006) w8132_0007) w8132_0008) w8132_0009)

end Levine.BookPair.IntegerChecks
