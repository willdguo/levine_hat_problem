import Levine.BookPairNumbers.Part036
import Levine.BookPairPriceData.Part036

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0506_0000 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 0=true := by decide +kernel

private theorem w0506_0001 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 1=true := by decide +kernel

private theorem w0506_0002 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 2=true := by decide +kernel

private theorem w0506_0003 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 3=true := by decide +kernel

private theorem w0506_0004 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 4=true := by decide +kernel

private theorem w0506_0005 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 5=true := by decide +kernel

private theorem w0506_0006 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 6=true := by decide +kernel

private theorem w0506_0007 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 7=true := by decide +kernel

private theorem w0506_0008 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 8=true := by decide +kernel

private theorem w0506_0009 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 9=true := by decide +kernel

private theorem w0506_0010 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 10=true := by decide +kernel

theorem batch0506_0000 : Machine.batch 9 0 Numbers.base0506 PriceData.ledger0506 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0506_0000) w0506_0001) w0506_0002) w0506_0003) w0506_0004) w0506_0005) w0506_0006) w0506_0007) w0506_0008) w0506_0009) w0506_0010)

private theorem w0386_0000 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 0=true := by decide +kernel

private theorem w0386_0001 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 1=true := by decide +kernel

private theorem w0386_0002 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 2=true := by decide +kernel

private theorem w0386_0003 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 3=true := by decide +kernel

private theorem w0386_0004 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 4=true := by decide +kernel

private theorem w0386_0005 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 5=true := by decide +kernel

private theorem w0386_0006 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 6=true := by decide +kernel

private theorem w0386_0007 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 7=true := by decide +kernel

private theorem w0386_0008 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 8=true := by decide +kernel

private theorem w0386_0009 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 9=true := by decide +kernel

private theorem w0386_0010 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 10=true := by decide +kernel

theorem batch0386_0000 : Machine.batch 9 0 Numbers.base0386 PriceData.ledger0386 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0386_0000) w0386_0001) w0386_0002) w0386_0003) w0386_0004) w0386_0005) w0386_0006) w0386_0007) w0386_0008) w0386_0009) w0386_0010)

private theorem w0360_0000 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 0=true := by decide +kernel

private theorem w0360_0001 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 1=true := by decide +kernel

private theorem w0360_0002 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 2=true := by decide +kernel

private theorem w0360_0003 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 3=true := by decide +kernel

private theorem w0360_0004 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 4=true := by decide +kernel

private theorem w0360_0005 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 5=true := by decide +kernel

private theorem w0360_0006 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 6=true := by decide +kernel

private theorem w0360_0007 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 7=true := by decide +kernel

private theorem w0360_0008 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 8=true := by decide +kernel

private theorem w0360_0009 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 9=true := by decide +kernel

private theorem w0360_0010 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 10=true := by decide +kernel

private theorem w0360_0011 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 11=true := by decide +kernel

theorem batch0360_0000 : Machine.batch 11 0 Numbers.base0360 PriceData.ledger0360 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0360_0000) w0360_0001) w0360_0002) w0360_0003) w0360_0004) w0360_0005) w0360_0006) w0360_0007) w0360_0008) w0360_0009) w0360_0010) w0360_0011)

private theorem w0496_0000 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 0=true := by decide +kernel

private theorem w0496_0001 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 1=true := by decide +kernel

private theorem w0496_0002 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 2=true := by decide +kernel

private theorem w0496_0003 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 3=true := by decide +kernel

private theorem w0496_0004 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 4=true := by decide +kernel

private theorem w0496_0005 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 5=true := by decide +kernel

private theorem w0496_0006 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 6=true := by decide +kernel

private theorem w0496_0007 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 7=true := by decide +kernel

private theorem w0496_0008 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 8=true := by decide +kernel

private theorem w0496_0009 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 9=true := by decide +kernel

private theorem w0496_0010 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 10=true := by decide +kernel

private theorem w0496_0011 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 11=true := by decide +kernel

theorem batch0496_0000 : Machine.batch 9 0 Numbers.base0496 PriceData.ledger0496 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0496_0000) w0496_0001) w0496_0002) w0496_0003) w0496_0004) w0496_0005) w0496_0006) w0496_0007) w0496_0008) w0496_0009) w0496_0010) w0496_0011)

private theorem w0529_0000 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 0=true := by decide +kernel

private theorem w0529_0001 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 1=true := by decide +kernel

private theorem w0529_0002 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 2=true := by decide +kernel

private theorem w0529_0003 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 3=true := by decide +kernel

private theorem w0529_0004 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 4=true := by decide +kernel

private theorem w0529_0005 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 5=true := by decide +kernel

private theorem w0529_0006 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 6=true := by decide +kernel

private theorem w0529_0007 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 7=true := by decide +kernel

private theorem w0529_0008 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 8=true := by decide +kernel

private theorem w0529_0009 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 9=true := by decide +kernel

private theorem w0529_0010 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 10=true := by decide +kernel

private theorem w0529_0011 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 11=true := by decide +kernel

private theorem w0529_0012 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 12=true := by decide +kernel

theorem batch0529_0000 : Machine.batch 9 0 Numbers.base0529 PriceData.ledger0529 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0529_0000) w0529_0001) w0529_0002) w0529_0003) w0529_0004) w0529_0005) w0529_0006) w0529_0007) w0529_0008) w0529_0009) w0529_0010) w0529_0011) w0529_0012)

private theorem w0399_0000 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 0=true := by decide +kernel

private theorem w0399_0001 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 1=true := by decide +kernel

private theorem w0399_0002 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 2=true := by decide +kernel

private theorem w0399_0003 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 3=true := by decide +kernel

private theorem w0399_0004 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 4=true := by decide +kernel

private theorem w0399_0005 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 5=true := by decide +kernel

private theorem w0399_0006 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 6=true := by decide +kernel

private theorem w0399_0007 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 7=true := by decide +kernel

private theorem w0399_0008 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 8=true := by decide +kernel

private theorem w0399_0009 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 9=true := by decide +kernel

private theorem w0399_0010 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 10=true := by decide +kernel

private theorem w0399_0011 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 11=true := by decide +kernel

private theorem w0399_0012 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 12=true := by decide +kernel

private theorem w0399_0013 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 13=true := by decide +kernel

theorem batch0399_0000 : Machine.batch 10 0 Numbers.base0399 PriceData.ledger0399 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0399_0000) w0399_0001) w0399_0002) w0399_0003) w0399_0004) w0399_0005) w0399_0006) w0399_0007) w0399_0008) w0399_0009) w0399_0010) w0399_0011) w0399_0012) w0399_0013)

end Levine.BookPair.IntegerChecks
