import Levine.BookPairNumbers.Part027
import Levine.BookPairPriceData.Part027

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0203_0000 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 0=true := by decide +kernel

private theorem w0203_0001 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 1=true := by decide +kernel

private theorem w0203_0002 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 2=true := by decide +kernel

private theorem w0203_0003 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 3=true := by decide +kernel

private theorem w0203_0004 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 4=true := by decide +kernel

private theorem w0203_0005 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 5=true := by decide +kernel

private theorem w0203_0006 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 6=true := by decide +kernel

private theorem w0203_0007 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 7=true := by decide +kernel

private theorem w0203_0008 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 8=true := by decide +kernel

private theorem w0203_0009 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 9=true := by decide +kernel

theorem batch0203_0000 : Machine.batch 10 0 Numbers.base0203 PriceData.ledger0203 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0203_0000) w0203_0001) w0203_0002) w0203_0003) w0203_0004) w0203_0005) w0203_0006) w0203_0007) w0203_0008) w0203_0009)

private theorem w0204_0000 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 0=true := by decide +kernel

private theorem w0204_0001 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 1=true := by decide +kernel

private theorem w0204_0002 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 2=true := by decide +kernel

private theorem w0204_0003 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 3=true := by decide +kernel

private theorem w0204_0004 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 4=true := by decide +kernel

private theorem w0204_0005 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 5=true := by decide +kernel

private theorem w0204_0006 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 6=true := by decide +kernel

private theorem w0204_0007 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 7=true := by decide +kernel

private theorem w0204_0008 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 8=true := by decide +kernel

private theorem w0204_0009 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 9=true := by decide +kernel

private theorem w0204_0010 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 10=true := by decide +kernel

private theorem w0204_0011 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 11=true := by decide +kernel

theorem batch0204_0000 : Machine.batch 11 0 Numbers.base0204 PriceData.ledger0204 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0204_0000) w0204_0001) w0204_0002) w0204_0003) w0204_0004) w0204_0005) w0204_0006) w0204_0007) w0204_0008) w0204_0009) w0204_0010) w0204_0011)

private theorem w0201_0000 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 0=true := by decide +kernel

private theorem w0201_0001 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 1=true := by decide +kernel

private theorem w0201_0002 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 2=true := by decide +kernel

private theorem w0201_0003 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 3=true := by decide +kernel

private theorem w0201_0004 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 4=true := by decide +kernel

private theorem w0201_0005 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 5=true := by decide +kernel

private theorem w0201_0006 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 6=true := by decide +kernel

private theorem w0201_0007 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 7=true := by decide +kernel

private theorem w0201_0008 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 8=true := by decide +kernel

private theorem w0201_0009 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 9=true := by decide +kernel

private theorem w0201_0010 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 10=true := by decide +kernel

private theorem w0201_0011 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 11=true := by decide +kernel

theorem batch0201_0000 : Machine.batch 11 0 Numbers.base0201 PriceData.ledger0201 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0201_0000) w0201_0001) w0201_0002) w0201_0003) w0201_0004) w0201_0005) w0201_0006) w0201_0007) w0201_0008) w0201_0009) w0201_0010) w0201_0011)

private theorem w0205_0000 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 0=true := by decide +kernel

private theorem w0205_0001 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 1=true := by decide +kernel

private theorem w0205_0002 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 2=true := by decide +kernel

private theorem w0205_0003 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 3=true := by decide +kernel

private theorem w0205_0004 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 4=true := by decide +kernel

private theorem w0205_0005 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 5=true := by decide +kernel

private theorem w0205_0006 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 6=true := by decide +kernel

private theorem w0205_0007 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 7=true := by decide +kernel

private theorem w0205_0008 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 8=true := by decide +kernel

private theorem w0205_0009 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 9=true := by decide +kernel

private theorem w0205_0010 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 10=true := by decide +kernel

private theorem w0205_0011 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 11=true := by decide +kernel

private theorem w0205_0012 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 12=true := by decide +kernel

private theorem w0205_0013 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 13=true := by decide +kernel

theorem batch0205_0000 : Machine.batch 12 0 Numbers.base0205 PriceData.ledger0205 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0205_0000) w0205_0001) w0205_0002) w0205_0003) w0205_0004) w0205_0005) w0205_0006) w0205_0007) w0205_0008) w0205_0009) w0205_0010) w0205_0011) w0205_0012) w0205_0013)

private theorem w0202_0000 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 0=true := by decide +kernel

private theorem w0202_0001 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 1=true := by decide +kernel

private theorem w0202_0002 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 2=true := by decide +kernel

private theorem w0202_0003 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 3=true := by decide +kernel

private theorem w0202_0004 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 4=true := by decide +kernel

private theorem w0202_0005 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 5=true := by decide +kernel

private theorem w0202_0006 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 6=true := by decide +kernel

private theorem w0202_0007 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 7=true := by decide +kernel

private theorem w0202_0008 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 8=true := by decide +kernel

private theorem w0202_0009 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 9=true := by decide +kernel

private theorem w0202_0010 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 10=true := by decide +kernel

private theorem w0202_0011 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 11=true := by decide +kernel

private theorem w0202_0012 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 12=true := by decide +kernel

private theorem w0202_0013 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 13=true := by decide +kernel

private theorem w0202_0014 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 14=true := by decide +kernel

theorem batch0202_0000 : Machine.batch 10 0 Numbers.base0202 PriceData.ledger0202 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0202_0000) w0202_0001) w0202_0002) w0202_0003) w0202_0004) w0202_0005) w0202_0006) w0202_0007) w0202_0008) w0202_0009) w0202_0010) w0202_0011) w0202_0012) w0202_0013) w0202_0014)

end Levine.BookPair.IntegerChecks
