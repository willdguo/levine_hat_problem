import Levine.BookPairNumbers.Part020
import Levine.BookPairPriceData.Part020

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0103_0000 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 0=true := by decide +kernel

private theorem w0103_0001 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 1=true := by decide +kernel

private theorem w0103_0002 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 2=true := by decide +kernel

private theorem w0103_0003 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 3=true := by decide +kernel

private theorem w0103_0004 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 4=true := by decide +kernel

private theorem w0103_0005 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 5=true := by decide +kernel

private theorem w0103_0006 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 6=true := by decide +kernel

private theorem w0103_0007 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 7=true := by decide +kernel

theorem batch0103_0000 : Machine.batch 9 0 Numbers.base0103 PriceData.ledger0103 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0103_0000) w0103_0001) w0103_0002) w0103_0003) w0103_0004) w0103_0005) w0103_0006) w0103_0007)

private theorem w0100_0000 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 0=true := by decide +kernel

private theorem w0100_0001 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 1=true := by decide +kernel

private theorem w0100_0002 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 2=true := by decide +kernel

private theorem w0100_0003 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 3=true := by decide +kernel

private theorem w0100_0004 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 4=true := by decide +kernel

private theorem w0100_0005 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 5=true := by decide +kernel

private theorem w0100_0006 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 6=true := by decide +kernel

private theorem w0100_0007 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 7=true := by decide +kernel

private theorem w0100_0008 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 8=true := by decide +kernel

private theorem w0100_0009 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 9=true := by decide +kernel

private theorem w0100_0010 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 10=true := by decide +kernel

theorem batch0100_0000 : Machine.batch 9 0 Numbers.base0100 PriceData.ledger0100 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0100_0000) w0100_0001) w0100_0002) w0100_0003) w0100_0004) w0100_0005) w0100_0006) w0100_0007) w0100_0008) w0100_0009) w0100_0010)

private theorem w0104_0000 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 0=true := by decide +kernel

private theorem w0104_0001 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 1=true := by decide +kernel

private theorem w0104_0002 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 2=true := by decide +kernel

private theorem w0104_0003 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 3=true := by decide +kernel

private theorem w0104_0004 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 4=true := by decide +kernel

private theorem w0104_0005 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 5=true := by decide +kernel

private theorem w0104_0006 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 6=true := by decide +kernel

private theorem w0104_0007 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 7=true := by decide +kernel

private theorem w0104_0008 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 8=true := by decide +kernel

private theorem w0104_0009 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 9=true := by decide +kernel

private theorem w0104_0010 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 10=true := by decide +kernel

theorem batch0104_0000 : Machine.batch 10 0 Numbers.base0104 PriceData.ledger0104 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0104_0000) w0104_0001) w0104_0002) w0104_0003) w0104_0004) w0104_0005) w0104_0006) w0104_0007) w0104_0008) w0104_0009) w0104_0010)

private theorem w0101_0000 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 0=true := by decide +kernel

private theorem w0101_0001 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 1=true := by decide +kernel

private theorem w0101_0002 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 2=true := by decide +kernel

private theorem w0101_0003 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 3=true := by decide +kernel

private theorem w0101_0004 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 4=true := by decide +kernel

private theorem w0101_0005 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 5=true := by decide +kernel

private theorem w0101_0006 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 6=true := by decide +kernel

private theorem w0101_0007 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 7=true := by decide +kernel

private theorem w0101_0008 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 8=true := by decide +kernel

private theorem w0101_0009 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 9=true := by decide +kernel

private theorem w0101_0010 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 10=true := by decide +kernel

theorem batch0101_0000 : Machine.batch 10 0 Numbers.base0101 PriceData.ledger0101 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0101_0000) w0101_0001) w0101_0002) w0101_0003) w0101_0004) w0101_0005) w0101_0006) w0101_0007) w0101_0008) w0101_0009) w0101_0010)

private theorem w0102_0000 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 0=true := by decide +kernel

private theorem w0102_0001 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 1=true := by decide +kernel

private theorem w0102_0002 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 2=true := by decide +kernel

private theorem w0102_0003 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 3=true := by decide +kernel

private theorem w0102_0004 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 4=true := by decide +kernel

private theorem w0102_0005 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 5=true := by decide +kernel

private theorem w0102_0006 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 6=true := by decide +kernel

private theorem w0102_0007 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 7=true := by decide +kernel

private theorem w0102_0008 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 8=true := by decide +kernel

private theorem w0102_0009 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 9=true := by decide +kernel

private theorem w0102_0010 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 10=true := by decide +kernel

private theorem w0102_0011 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 11=true := by decide +kernel

private theorem w0102_0012 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 12=true := by decide +kernel

private theorem w0102_0013 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 13=true := by decide +kernel

theorem batch0102_0000 : Machine.batch 11 0 Numbers.base0102 PriceData.ledger0102 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0102_0000) w0102_0001) w0102_0002) w0102_0003) w0102_0004) w0102_0005) w0102_0006) w0102_0007) w0102_0008) w0102_0009) w0102_0010) w0102_0011) w0102_0012) w0102_0013)

end Levine.BookPair.IntegerChecks
