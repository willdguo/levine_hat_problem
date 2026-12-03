import Levine.BookPairNumbers.Part085
import Levine.BookPairPriceData.Part085

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8353_0000 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 0=true := by decide +kernel

private theorem w8353_0001 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 1=true := by decide +kernel

private theorem w8353_0002 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 2=true := by decide +kernel

private theorem w8353_0003 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 3=true := by decide +kernel

private theorem w8353_0004 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 4=true := by decide +kernel

private theorem w8353_0005 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 5=true := by decide +kernel

private theorem w8353_0006 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 6=true := by decide +kernel

private theorem w8353_0007 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 7=true := by decide +kernel

private theorem w8353_0008 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 8=true := by decide +kernel

private theorem w8353_0009 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 9=true := by decide +kernel

private theorem w8353_0010 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 10=true := by decide +kernel

theorem batch8353_0000 : Machine.batch 9 2 Numbers.base8353 PriceData.ledger8353 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8353_0000) w8353_0001) w8353_0002) w8353_0003) w8353_0004) w8353_0005) w8353_0006) w8353_0007) w8353_0008) w8353_0009) w8353_0010)

private theorem w8359_0000 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 0=true := by decide +kernel

private theorem w8359_0001 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 1=true := by decide +kernel

private theorem w8359_0002 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 2=true := by decide +kernel

private theorem w8359_0003 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 3=true := by decide +kernel

private theorem w8359_0004 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 4=true := by decide +kernel

private theorem w8359_0005 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 5=true := by decide +kernel

private theorem w8359_0006 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 6=true := by decide +kernel

private theorem w8359_0007 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 7=true := by decide +kernel

private theorem w8359_0008 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 8=true := by decide +kernel

private theorem w8359_0009 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 9=true := by decide +kernel

private theorem w8359_0010 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 10=true := by decide +kernel

private theorem w8359_0011 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 11=true := by decide +kernel

private theorem w8359_0012 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 12=true := by decide +kernel

private theorem w8359_0013 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 13=true := by decide +kernel

private theorem w8359_0014 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 14=true := by decide +kernel

private theorem w8359_0015 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 15=true := by decide +kernel

private theorem w8359_0016 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 16=true := by decide +kernel

private theorem w8359_0017 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 17=true := by decide +kernel

private theorem w8359_0018 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 18=true := by decide +kernel

theorem batch8359_0000 : Machine.batch 9 2 Numbers.base8359 PriceData.ledger8359 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8359_0000) w8359_0001) w8359_0002) w8359_0003) w8359_0004) w8359_0005) w8359_0006) w8359_0007) w8359_0008) w8359_0009) w8359_0010) w8359_0011) w8359_0012) w8359_0013) w8359_0014) w8359_0015) w8359_0016) w8359_0017) w8359_0018)

end Levine.BookPair.IntegerChecks
