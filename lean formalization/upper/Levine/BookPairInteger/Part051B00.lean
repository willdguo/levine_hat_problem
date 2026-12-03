import Levine.BookPairNumbers.Part051
import Levine.BookPairPriceData.Part051

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1444_0000 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 0=true := by decide +kernel

private theorem w1444_0001 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 1=true := by decide +kernel

private theorem w1444_0002 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 2=true := by decide +kernel

private theorem w1444_0003 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 3=true := by decide +kernel

private theorem w1444_0004 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 4=true := by decide +kernel

private theorem w1444_0005 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 5=true := by decide +kernel

private theorem w1444_0006 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 6=true := by decide +kernel

private theorem w1444_0007 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 7=true := by decide +kernel

private theorem w1444_0008 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 8=true := by decide +kernel

private theorem w1444_0009 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 9=true := by decide +kernel

theorem batch1444_0000 : Machine.batch 10 0 Numbers.base1444 PriceData.ledger1444 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1444_0000) w1444_0001) w1444_0002) w1444_0003) w1444_0004) w1444_0005) w1444_0006) w1444_0007) w1444_0008) w1444_0009)

private theorem w1433_0000 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 0=true := by decide +kernel

private theorem w1433_0001 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 1=true := by decide +kernel

private theorem w1433_0002 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 2=true := by decide +kernel

private theorem w1433_0003 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 3=true := by decide +kernel

private theorem w1433_0004 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 4=true := by decide +kernel

private theorem w1433_0005 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 5=true := by decide +kernel

private theorem w1433_0006 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 6=true := by decide +kernel

private theorem w1433_0007 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 7=true := by decide +kernel

private theorem w1433_0008 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 8=true := by decide +kernel

private theorem w1433_0009 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 9=true := by decide +kernel

private theorem w1433_0010 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 10=true := by decide +kernel

private theorem w1433_0011 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 11=true := by decide +kernel

theorem batch1433_0000 : Machine.batch 11 0 Numbers.base1433 PriceData.ledger1433 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1433_0000) w1433_0001) w1433_0002) w1433_0003) w1433_0004) w1433_0005) w1433_0006) w1433_0007) w1433_0008) w1433_0009) w1433_0010) w1433_0011)

private theorem w1448_0000 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 0=true := by decide +kernel

private theorem w1448_0001 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 1=true := by decide +kernel

private theorem w1448_0002 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 2=true := by decide +kernel

private theorem w1448_0003 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 3=true := by decide +kernel

private theorem w1448_0004 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 4=true := by decide +kernel

private theorem w1448_0005 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 5=true := by decide +kernel

private theorem w1448_0006 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 6=true := by decide +kernel

private theorem w1448_0007 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 7=true := by decide +kernel

private theorem w1448_0008 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 8=true := by decide +kernel

private theorem w1448_0009 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 9=true := by decide +kernel

private theorem w1448_0010 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 10=true := by decide +kernel

private theorem w1448_0011 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 11=true := by decide +kernel

theorem batch1448_0000 : Machine.batch 11 0 Numbers.base1448 PriceData.ledger1448 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1448_0000) w1448_0001) w1448_0002) w1448_0003) w1448_0004) w1448_0005) w1448_0006) w1448_0007) w1448_0008) w1448_0009) w1448_0010) w1448_0011)

private theorem w1449_0000 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 0=true := by decide +kernel

private theorem w1449_0001 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 1=true := by decide +kernel

private theorem w1449_0002 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 2=true := by decide +kernel

private theorem w1449_0003 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 3=true := by decide +kernel

private theorem w1449_0004 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 4=true := by decide +kernel

private theorem w1449_0005 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 5=true := by decide +kernel

private theorem w1449_0006 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 6=true := by decide +kernel

private theorem w1449_0007 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 7=true := by decide +kernel

private theorem w1449_0008 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 8=true := by decide +kernel

private theorem w1449_0009 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 9=true := by decide +kernel

private theorem w1449_0010 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 10=true := by decide +kernel

private theorem w1449_0011 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 11=true := by decide +kernel

theorem batch1449_0000 : Machine.batch 11 0 Numbers.base1449 PriceData.ledger1449 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1449_0000) w1449_0001) w1449_0002) w1449_0003) w1449_0004) w1449_0005) w1449_0006) w1449_0007) w1449_0008) w1449_0009) w1449_0010) w1449_0011)

private theorem w1454_0000 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 0=true := by decide +kernel

private theorem w1454_0001 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 1=true := by decide +kernel

private theorem w1454_0002 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 2=true := by decide +kernel

private theorem w1454_0003 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 3=true := by decide +kernel

private theorem w1454_0004 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 4=true := by decide +kernel

private theorem w1454_0005 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 5=true := by decide +kernel

private theorem w1454_0006 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 6=true := by decide +kernel

private theorem w1454_0007 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 7=true := by decide +kernel

private theorem w1454_0008 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 8=true := by decide +kernel

private theorem w1454_0009 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 9=true := by decide +kernel

private theorem w1454_0010 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 10=true := by decide +kernel

private theorem w1454_0011 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 11=true := by decide +kernel

theorem batch1454_0000 : Machine.batch 11 0 Numbers.base1454 PriceData.ledger1454 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1454_0000) w1454_0001) w1454_0002) w1454_0003) w1454_0004) w1454_0005) w1454_0006) w1454_0007) w1454_0008) w1454_0009) w1454_0010) w1454_0011)

private theorem w1462_0000 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 0=true := by decide +kernel

private theorem w1462_0001 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 1=true := by decide +kernel

private theorem w1462_0002 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 2=true := by decide +kernel

private theorem w1462_0003 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 3=true := by decide +kernel

private theorem w1462_0004 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 4=true := by decide +kernel

private theorem w1462_0005 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 5=true := by decide +kernel

private theorem w1462_0006 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 6=true := by decide +kernel

private theorem w1462_0007 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 7=true := by decide +kernel

private theorem w1462_0008 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 8=true := by decide +kernel

private theorem w1462_0009 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 9=true := by decide +kernel

private theorem w1462_0010 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 10=true := by decide +kernel

private theorem w1462_0011 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 11=true := by decide +kernel

theorem batch1462_0000 : Machine.batch 11 0 Numbers.base1462 PriceData.ledger1462 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1462_0000) w1462_0001) w1462_0002) w1462_0003) w1462_0004) w1462_0005) w1462_0006) w1462_0007) w1462_0008) w1462_0009) w1462_0010) w1462_0011)

end Levine.BookPair.IntegerChecks
