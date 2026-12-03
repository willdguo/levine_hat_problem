import Levine.BookPairNumbers.Part064
import Levine.BookPairPriceData.Part064

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8077_0000 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 0=true := by decide +kernel

private theorem w8077_0001 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 1=true := by decide +kernel

private theorem w8077_0002 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 2=true := by decide +kernel

private theorem w8077_0003 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 3=true := by decide +kernel

private theorem w8077_0004 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 4=true := by decide +kernel

private theorem w8077_0005 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 5=true := by decide +kernel

private theorem w8077_0006 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 6=true := by decide +kernel

private theorem w8077_0007 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 7=true := by decide +kernel

private theorem w8077_0008 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 8=true := by decide +kernel

private theorem w8077_0009 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 9=true := by decide +kernel

private theorem w8077_0010 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 10=true := by decide +kernel

private theorem w8077_0011 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 11=true := by decide +kernel

private theorem w8077_0012 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 12=true := by decide +kernel

private theorem w8077_0013 : Machine.window 8 0 Numbers.base8077 PriceData.ledger8077 96 13=true := by decide +kernel

theorem batch8077_0000 : Machine.batch 8 0 Numbers.base8077 PriceData.ledger8077 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8077_0000) w8077_0001) w8077_0002) w8077_0003) w8077_0004) w8077_0005) w8077_0006) w8077_0007) w8077_0008) w8077_0009) w8077_0010) w8077_0011) w8077_0012) w8077_0013)

private theorem w8023_0000 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 0=true := by decide +kernel

private theorem w8023_0001 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 1=true := by decide +kernel

private theorem w8023_0002 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 2=true := by decide +kernel

private theorem w8023_0003 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 3=true := by decide +kernel

private theorem w8023_0004 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 4=true := by decide +kernel

private theorem w8023_0005 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 5=true := by decide +kernel

private theorem w8023_0006 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 6=true := by decide +kernel

private theorem w8023_0007 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 7=true := by decide +kernel

private theorem w8023_0008 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 8=true := by decide +kernel

private theorem w8023_0009 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 9=true := by decide +kernel

private theorem w8023_0010 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 10=true := by decide +kernel

private theorem w8023_0011 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 11=true := by decide +kernel

private theorem w8023_0012 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 12=true := by decide +kernel

private theorem w8023_0013 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 13=true := by decide +kernel

private theorem w8023_0014 : Machine.window 8 0 Numbers.base8023 PriceData.ledger8023 96 14=true := by decide +kernel

theorem batch8023_0000 : Machine.batch 8 0 Numbers.base8023 PriceData.ledger8023 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8023_0000) w8023_0001) w8023_0002) w8023_0003) w8023_0004) w8023_0005) w8023_0006) w8023_0007) w8023_0008) w8023_0009) w8023_0010) w8023_0011) w8023_0012) w8023_0013) w8023_0014)

end Levine.BookPair.IntegerChecks
