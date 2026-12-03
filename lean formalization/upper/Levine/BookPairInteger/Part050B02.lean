import Levine.BookPairNumbers.Part050
import Levine.BookPairPriceData.Part050

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1432_0000 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 0=true := by decide +kernel

private theorem w1432_0001 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 1=true := by decide +kernel

private theorem w1432_0002 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 2=true := by decide +kernel

private theorem w1432_0003 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 3=true := by decide +kernel

private theorem w1432_0004 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 4=true := by decide +kernel

private theorem w1432_0005 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 5=true := by decide +kernel

private theorem w1432_0006 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 6=true := by decide +kernel

private theorem w1432_0007 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 7=true := by decide +kernel

private theorem w1432_0008 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 8=true := by decide +kernel

private theorem w1432_0009 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 9=true := by decide +kernel

private theorem w1432_0010 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 10=true := by decide +kernel

private theorem w1432_0011 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 11=true := by decide +kernel

private theorem w1432_0012 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 12=true := by decide +kernel

private theorem w1432_0013 : Machine.window 12 0 Numbers.base1432 PriceData.ledger1432 96 13=true := by decide +kernel

theorem batch1432_0000 : Machine.batch 12 0 Numbers.base1432 PriceData.ledger1432 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1432_0000) w1432_0001) w1432_0002) w1432_0003) w1432_0004) w1432_0005) w1432_0006) w1432_0007) w1432_0008) w1432_0009) w1432_0010) w1432_0011) w1432_0012) w1432_0013)

private theorem w1418_0000 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 0=true := by decide +kernel

private theorem w1418_0001 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 1=true := by decide +kernel

private theorem w1418_0002 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 2=true := by decide +kernel

private theorem w1418_0003 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 3=true := by decide +kernel

private theorem w1418_0004 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 4=true := by decide +kernel

private theorem w1418_0005 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 5=true := by decide +kernel

private theorem w1418_0006 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 6=true := by decide +kernel

private theorem w1418_0007 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 7=true := by decide +kernel

private theorem w1418_0008 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 8=true := by decide +kernel

private theorem w1418_0009 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 9=true := by decide +kernel

private theorem w1418_0010 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 10=true := by decide +kernel

private theorem w1418_0011 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 11=true := by decide +kernel

private theorem w1418_0012 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 12=true := by decide +kernel

private theorem w1418_0013 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 13=true := by decide +kernel

private theorem w1418_0014 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 14=true := by decide +kernel

private theorem w1418_0015 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 15=true := by decide +kernel

private theorem w1418_0016 : Machine.window 11 0 Numbers.base1418 PriceData.ledger1418 96 16=true := by decide +kernel

theorem batch1418_0000 : Machine.batch 11 0 Numbers.base1418 PriceData.ledger1418 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1418_0000) w1418_0001) w1418_0002) w1418_0003) w1418_0004) w1418_0005) w1418_0006) w1418_0007) w1418_0008) w1418_0009) w1418_0010) w1418_0011) w1418_0012) w1418_0013) w1418_0014) w1418_0015) w1418_0016)

private theorem w1419_0000 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 0=true := by decide +kernel

private theorem w1419_0001 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 1=true := by decide +kernel

private theorem w1419_0002 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 2=true := by decide +kernel

private theorem w1419_0003 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 3=true := by decide +kernel

private theorem w1419_0004 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 4=true := by decide +kernel

private theorem w1419_0005 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 5=true := by decide +kernel

private theorem w1419_0006 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 6=true := by decide +kernel

private theorem w1419_0007 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 7=true := by decide +kernel

private theorem w1419_0008 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 8=true := by decide +kernel

private theorem w1419_0009 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 9=true := by decide +kernel

private theorem w1419_0010 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 10=true := by decide +kernel

private theorem w1419_0011 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 11=true := by decide +kernel

private theorem w1419_0012 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 12=true := by decide +kernel

private theorem w1419_0013 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 13=true := by decide +kernel

private theorem w1419_0014 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 14=true := by decide +kernel

private theorem w1419_0015 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 15=true := by decide +kernel

private theorem w1419_0016 : Machine.window 11 0 Numbers.base1419 PriceData.ledger1419 96 16=true := by decide +kernel

theorem batch1419_0000 : Machine.batch 11 0 Numbers.base1419 PriceData.ledger1419 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1419_0000) w1419_0001) w1419_0002) w1419_0003) w1419_0004) w1419_0005) w1419_0006) w1419_0007) w1419_0008) w1419_0009) w1419_0010) w1419_0011) w1419_0012) w1419_0013) w1419_0014) w1419_0015) w1419_0016)

end Levine.BookPair.IntegerChecks
