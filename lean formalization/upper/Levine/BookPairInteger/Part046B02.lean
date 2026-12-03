import Levine.BookPairNumbers.Part046
import Levine.BookPairPriceData.Part046

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1188_0000 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 0=true := by decide +kernel

private theorem w1188_0001 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 1=true := by decide +kernel

private theorem w1188_0002 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 2=true := by decide +kernel

private theorem w1188_0003 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 3=true := by decide +kernel

private theorem w1188_0004 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 4=true := by decide +kernel

private theorem w1188_0005 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 5=true := by decide +kernel

private theorem w1188_0006 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 6=true := by decide +kernel

private theorem w1188_0007 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 7=true := by decide +kernel

private theorem w1188_0008 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 8=true := by decide +kernel

private theorem w1188_0009 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 9=true := by decide +kernel

private theorem w1188_0010 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 10=true := by decide +kernel

private theorem w1188_0011 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 11=true := by decide +kernel

private theorem w1188_0012 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 12=true := by decide +kernel

theorem batch1188_0000 : Machine.batch 9 0 Numbers.base1188 PriceData.ledger1188 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1188_0000) w1188_0001) w1188_0002) w1188_0003) w1188_0004) w1188_0005) w1188_0006) w1188_0007) w1188_0008) w1188_0009) w1188_0010) w1188_0011) w1188_0012)

private theorem w1145_0000 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 0=true := by decide +kernel

private theorem w1145_0001 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 1=true := by decide +kernel

private theorem w1145_0002 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 2=true := by decide +kernel

private theorem w1145_0003 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 3=true := by decide +kernel

private theorem w1145_0004 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 4=true := by decide +kernel

private theorem w1145_0005 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 5=true := by decide +kernel

private theorem w1145_0006 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 6=true := by decide +kernel

private theorem w1145_0007 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 7=true := by decide +kernel

private theorem w1145_0008 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 8=true := by decide +kernel

private theorem w1145_0009 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 9=true := by decide +kernel

private theorem w1145_0010 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 10=true := by decide +kernel

private theorem w1145_0011 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 11=true := by decide +kernel

private theorem w1145_0012 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 12=true := by decide +kernel

theorem batch1145_0000 : Machine.batch 9 0 Numbers.base1145 PriceData.ledger1145 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1145_0000) w1145_0001) w1145_0002) w1145_0003) w1145_0004) w1145_0005) w1145_0006) w1145_0007) w1145_0008) w1145_0009) w1145_0010) w1145_0011) w1145_0012)

end Levine.BookPair.IntegerChecks
