import Levine.BookPairNumbers.Part043
import Levine.BookPairPriceData.Part043

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1002_0000 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 0=true := by decide +kernel

private theorem w1002_0001 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 1=true := by decide +kernel

private theorem w1002_0002 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 2=true := by decide +kernel

private theorem w1002_0003 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 3=true := by decide +kernel

private theorem w1002_0004 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 4=true := by decide +kernel

private theorem w1002_0005 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 5=true := by decide +kernel

private theorem w1002_0006 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 6=true := by decide +kernel

private theorem w1002_0007 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 7=true := by decide +kernel

private theorem w1002_0008 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 8=true := by decide +kernel

private theorem w1002_0009 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 9=true := by decide +kernel

private theorem w1002_0010 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 10=true := by decide +kernel

theorem batch1002_0000 : Machine.batch 10 0 Numbers.base1002 PriceData.ledger1002 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1002_0000) w1002_0001) w1002_0002) w1002_0003) w1002_0004) w1002_0005) w1002_0006) w1002_0007) w1002_0008) w1002_0009) w1002_0010)

private theorem w1001_0000 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 0=true := by decide +kernel

private theorem w1001_0001 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 1=true := by decide +kernel

private theorem w1001_0002 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 2=true := by decide +kernel

private theorem w1001_0003 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 3=true := by decide +kernel

private theorem w1001_0004 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 4=true := by decide +kernel

private theorem w1001_0005 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 5=true := by decide +kernel

private theorem w1001_0006 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 6=true := by decide +kernel

private theorem w1001_0007 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 7=true := by decide +kernel

private theorem w1001_0008 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 8=true := by decide +kernel

private theorem w1001_0009 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 9=true := by decide +kernel

private theorem w1001_0010 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 10=true := by decide +kernel

theorem batch1001_0000 : Machine.batch 9 0 Numbers.base1001 PriceData.ledger1001 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1001_0000) w1001_0001) w1001_0002) w1001_0003) w1001_0004) w1001_0005) w1001_0006) w1001_0007) w1001_0008) w1001_0009) w1001_0010)

private theorem w1008_0000 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 0=true := by decide +kernel

private theorem w1008_0001 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 1=true := by decide +kernel

private theorem w1008_0002 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 2=true := by decide +kernel

private theorem w1008_0003 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 3=true := by decide +kernel

private theorem w1008_0004 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 4=true := by decide +kernel

private theorem w1008_0005 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 5=true := by decide +kernel

private theorem w1008_0006 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 6=true := by decide +kernel

private theorem w1008_0007 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 7=true := by decide +kernel

private theorem w1008_0008 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 8=true := by decide +kernel

private theorem w1008_0009 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 9=true := by decide +kernel

private theorem w1008_0010 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 10=true := by decide +kernel

private theorem w1008_0011 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 11=true := by decide +kernel

theorem batch1008_0000 : Machine.batch 10 0 Numbers.base1008 PriceData.ledger1008 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1008_0000) w1008_0001) w1008_0002) w1008_0003) w1008_0004) w1008_0005) w1008_0006) w1008_0007) w1008_0008) w1008_0009) w1008_0010) w1008_0011)

private theorem w0996_0000 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 0=true := by decide +kernel

private theorem w0996_0001 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 1=true := by decide +kernel

private theorem w0996_0002 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 2=true := by decide +kernel

private theorem w0996_0003 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 3=true := by decide +kernel

private theorem w0996_0004 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 4=true := by decide +kernel

private theorem w0996_0005 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 5=true := by decide +kernel

private theorem w0996_0006 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 6=true := by decide +kernel

private theorem w0996_0007 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 7=true := by decide +kernel

private theorem w0996_0008 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 8=true := by decide +kernel

private theorem w0996_0009 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 9=true := by decide +kernel

private theorem w0996_0010 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 10=true := by decide +kernel

private theorem w0996_0011 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 11=true := by decide +kernel

private theorem w0996_0012 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 12=true := by decide +kernel

theorem batch0996_0000 : Machine.batch 10 0 Numbers.base0996 PriceData.ledger0996 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0996_0000) w0996_0001) w0996_0002) w0996_0003) w0996_0004) w0996_0005) w0996_0006) w0996_0007) w0996_0008) w0996_0009) w0996_0010) w0996_0011) w0996_0012)

private theorem w0994_0000 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 0=true := by decide +kernel

private theorem w0994_0001 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 1=true := by decide +kernel

private theorem w0994_0002 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 2=true := by decide +kernel

private theorem w0994_0003 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 3=true := by decide +kernel

private theorem w0994_0004 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 4=true := by decide +kernel

private theorem w0994_0005 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 5=true := by decide +kernel

private theorem w0994_0006 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 6=true := by decide +kernel

private theorem w0994_0007 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 7=true := by decide +kernel

private theorem w0994_0008 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 8=true := by decide +kernel

private theorem w0994_0009 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 9=true := by decide +kernel

private theorem w0994_0010 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 10=true := by decide +kernel

private theorem w0994_0011 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 11=true := by decide +kernel

private theorem w0994_0012 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 12=true := by decide +kernel

private theorem w0994_0013 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 13=true := by decide +kernel

private theorem w0994_0014 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 14=true := by decide +kernel

private theorem w0994_0015 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 15=true := by decide +kernel

private theorem w0994_0016 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 16=true := by decide +kernel

theorem batch0994_0000 : Machine.batch 8 0 Numbers.base0994 PriceData.ledger0994 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0994_0000) w0994_0001) w0994_0002) w0994_0003) w0994_0004) w0994_0005) w0994_0006) w0994_0007) w0994_0008) w0994_0009) w0994_0010) w0994_0011) w0994_0012) w0994_0013) w0994_0014) w0994_0015) w0994_0016)

end Levine.BookPair.IntegerChecks
