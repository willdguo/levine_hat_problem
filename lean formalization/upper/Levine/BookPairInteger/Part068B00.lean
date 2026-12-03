import Levine.BookPairNumbers.Part068
import Levine.BookPairPriceData.Part068

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8134_0000 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 0=true := by decide +kernel

private theorem w8134_0001 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 1=true := by decide +kernel

private theorem w8134_0002 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 2=true := by decide +kernel

private theorem w8134_0003 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 3=true := by decide +kernel

private theorem w8134_0004 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 4=true := by decide +kernel

private theorem w8134_0005 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 5=true := by decide +kernel

private theorem w8134_0006 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 6=true := by decide +kernel

private theorem w8134_0007 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 7=true := by decide +kernel

private theorem w8134_0008 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 8=true := by decide +kernel

private theorem w8134_0009 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 9=true := by decide +kernel

theorem batch8134_0000 : Machine.batch 10 1 Numbers.base8134 PriceData.ledger8134 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8134_0000) w8134_0001) w8134_0002) w8134_0003) w8134_0004) w8134_0005) w8134_0006) w8134_0007) w8134_0008) w8134_0009)

private theorem w8135_0000 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 0=true := by decide +kernel

private theorem w8135_0001 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 1=true := by decide +kernel

private theorem w8135_0002 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 2=true := by decide +kernel

private theorem w8135_0003 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 3=true := by decide +kernel

private theorem w8135_0004 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 4=true := by decide +kernel

private theorem w8135_0005 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 5=true := by decide +kernel

private theorem w8135_0006 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 6=true := by decide +kernel

private theorem w8135_0007 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 7=true := by decide +kernel

private theorem w8135_0008 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 8=true := by decide +kernel

private theorem w8135_0009 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 9=true := by decide +kernel

private theorem w8135_0010 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 10=true := by decide +kernel

private theorem w8135_0011 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 11=true := by decide +kernel

theorem batch8135_0000 : Machine.batch 11 1 Numbers.base8135 PriceData.ledger8135 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8135_0000) w8135_0001) w8135_0002) w8135_0003) w8135_0004) w8135_0005) w8135_0006) w8135_0007) w8135_0008) w8135_0009) w8135_0010) w8135_0011)

end Levine.BookPair.IntegerChecks
