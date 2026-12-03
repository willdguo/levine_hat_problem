import Levine.BookPairNumbers.Part053
import Levine.BookPairPriceData.Part053

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w2135_0000 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 0=true := by decide +kernel

private theorem w2135_0001 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 1=true := by decide +kernel

private theorem w2135_0002 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 2=true := by decide +kernel

private theorem w2135_0003 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 3=true := by decide +kernel

private theorem w2135_0004 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 4=true := by decide +kernel

private theorem w2135_0005 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 5=true := by decide +kernel

private theorem w2135_0006 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 6=true := by decide +kernel

private theorem w2135_0007 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 7=true := by decide +kernel

private theorem w2135_0008 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 8=true := by decide +kernel

private theorem w2135_0009 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 9=true := by decide +kernel

private theorem w2135_0010 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 10=true := by decide +kernel

private theorem w2135_0011 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 11=true := by decide +kernel

theorem batch2135_0000 : Machine.batch 11 0 Numbers.base2135 PriceData.ledger2135 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2135_0000) w2135_0001) w2135_0002) w2135_0003) w2135_0004) w2135_0005) w2135_0006) w2135_0007) w2135_0008) w2135_0009) w2135_0010) w2135_0011)

private theorem w2043_0000 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 0=true := by decide +kernel

private theorem w2043_0001 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 1=true := by decide +kernel

private theorem w2043_0002 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 2=true := by decide +kernel

private theorem w2043_0003 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 3=true := by decide +kernel

private theorem w2043_0004 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 4=true := by decide +kernel

private theorem w2043_0005 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 5=true := by decide +kernel

private theorem w2043_0006 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 6=true := by decide +kernel

private theorem w2043_0007 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 7=true := by decide +kernel

private theorem w2043_0008 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 8=true := by decide +kernel

private theorem w2043_0009 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 9=true := by decide +kernel

private theorem w2043_0010 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 10=true := by decide +kernel

private theorem w2043_0011 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 11=true := by decide +kernel

private theorem w2043_0012 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 12=true := by decide +kernel

theorem batch2043_0000 : Machine.batch 10 0 Numbers.base2043 PriceData.ledger2043 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2043_0000) w2043_0001) w2043_0002) w2043_0003) w2043_0004) w2043_0005) w2043_0006) w2043_0007) w2043_0008) w2043_0009) w2043_0010) w2043_0011) w2043_0012)

private theorem w2048_0000 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 0=true := by decide +kernel

private theorem w2048_0001 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 1=true := by decide +kernel

private theorem w2048_0002 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 2=true := by decide +kernel

private theorem w2048_0003 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 3=true := by decide +kernel

private theorem w2048_0004 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 4=true := by decide +kernel

private theorem w2048_0005 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 5=true := by decide +kernel

private theorem w2048_0006 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 6=true := by decide +kernel

private theorem w2048_0007 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 7=true := by decide +kernel

private theorem w2048_0008 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 8=true := by decide +kernel

private theorem w2048_0009 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 9=true := by decide +kernel

private theorem w2048_0010 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 10=true := by decide +kernel

private theorem w2048_0011 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 11=true := by decide +kernel

private theorem w2048_0012 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 12=true := by decide +kernel

private theorem w2048_0013 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 13=true := by decide +kernel

private theorem w2048_0014 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 14=true := by decide +kernel

theorem batch2048_0000 : Machine.batch 10 0 Numbers.base2048 PriceData.ledger2048 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2048_0000) w2048_0001) w2048_0002) w2048_0003) w2048_0004) w2048_0005) w2048_0006) w2048_0007) w2048_0008) w2048_0009) w2048_0010) w2048_0011) w2048_0012) w2048_0013) w2048_0014)

end Levine.BookPair.IntegerChecks
