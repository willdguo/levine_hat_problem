import Levine.BookPairNumbers.Part021
import Levine.BookPairPriceData.Part021

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0111_0000 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 0=true := by decide +kernel

private theorem w0111_0001 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 1=true := by decide +kernel

private theorem w0111_0002 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 2=true := by decide +kernel

private theorem w0111_0003 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 3=true := by decide +kernel

private theorem w0111_0004 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 4=true := by decide +kernel

private theorem w0111_0005 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 5=true := by decide +kernel

private theorem w0111_0006 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 6=true := by decide +kernel

private theorem w0111_0007 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 7=true := by decide +kernel

private theorem w0111_0008 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 8=true := by decide +kernel

private theorem w0111_0009 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 9=true := by decide +kernel

theorem batch0111_0000 : Machine.batch 10 0 Numbers.base0111 PriceData.ledger0111 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0111_0000) w0111_0001) w0111_0002) w0111_0003) w0111_0004) w0111_0005) w0111_0006) w0111_0007) w0111_0008) w0111_0009)

private theorem w0108_0000 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 0=true := by decide +kernel

private theorem w0108_0001 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 1=true := by decide +kernel

private theorem w0108_0002 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 2=true := by decide +kernel

private theorem w0108_0003 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 3=true := by decide +kernel

private theorem w0108_0004 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 4=true := by decide +kernel

private theorem w0108_0005 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 5=true := by decide +kernel

private theorem w0108_0006 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 6=true := by decide +kernel

private theorem w0108_0007 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 7=true := by decide +kernel

private theorem w0108_0008 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 8=true := by decide +kernel

private theorem w0108_0009 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 9=true := by decide +kernel

theorem batch0108_0000 : Machine.batch 10 0 Numbers.base0108 PriceData.ledger0108 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0108_0000) w0108_0001) w0108_0002) w0108_0003) w0108_0004) w0108_0005) w0108_0006) w0108_0007) w0108_0008) w0108_0009)

private theorem w0110_0000 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 0=true := by decide +kernel

private theorem w0110_0001 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 1=true := by decide +kernel

private theorem w0110_0002 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 2=true := by decide +kernel

private theorem w0110_0003 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 3=true := by decide +kernel

private theorem w0110_0004 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 4=true := by decide +kernel

private theorem w0110_0005 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 5=true := by decide +kernel

private theorem w0110_0006 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 6=true := by decide +kernel

private theorem w0110_0007 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 7=true := by decide +kernel

private theorem w0110_0008 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 8=true := by decide +kernel

private theorem w0110_0009 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 9=true := by decide +kernel

private theorem w0110_0010 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 10=true := by decide +kernel

theorem batch0110_0000 : Machine.batch 10 0 Numbers.base0110 PriceData.ledger0110 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0110_0000) w0110_0001) w0110_0002) w0110_0003) w0110_0004) w0110_0005) w0110_0006) w0110_0007) w0110_0008) w0110_0009) w0110_0010)

private theorem w0106_0000 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 0=true := by decide +kernel

private theorem w0106_0001 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 1=true := by decide +kernel

private theorem w0106_0002 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 2=true := by decide +kernel

private theorem w0106_0003 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 3=true := by decide +kernel

private theorem w0106_0004 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 4=true := by decide +kernel

private theorem w0106_0005 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 5=true := by decide +kernel

private theorem w0106_0006 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 6=true := by decide +kernel

private theorem w0106_0007 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 7=true := by decide +kernel

private theorem w0106_0008 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 8=true := by decide +kernel

private theorem w0106_0009 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 9=true := by decide +kernel

private theorem w0106_0010 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 10=true := by decide +kernel

theorem batch0106_0000 : Machine.batch 10 0 Numbers.base0106 PriceData.ledger0106 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0106_0000) w0106_0001) w0106_0002) w0106_0003) w0106_0004) w0106_0005) w0106_0006) w0106_0007) w0106_0008) w0106_0009) w0106_0010)

private theorem w0121_0000 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 0=true := by decide +kernel

private theorem w0121_0001 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 1=true := by decide +kernel

private theorem w0121_0002 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 2=true := by decide +kernel

private theorem w0121_0003 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 3=true := by decide +kernel

private theorem w0121_0004 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 4=true := by decide +kernel

private theorem w0121_0005 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 5=true := by decide +kernel

private theorem w0121_0006 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 6=true := by decide +kernel

private theorem w0121_0007 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 7=true := by decide +kernel

private theorem w0121_0008 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 8=true := by decide +kernel

private theorem w0121_0009 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 9=true := by decide +kernel

private theorem w0121_0010 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 10=true := by decide +kernel

theorem batch0121_0000 : Machine.batch 10 0 Numbers.base0121 PriceData.ledger0121 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0121_0000) w0121_0001) w0121_0002) w0121_0003) w0121_0004) w0121_0005) w0121_0006) w0121_0007) w0121_0008) w0121_0009) w0121_0010)

private theorem w0112_0000 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 0=true := by decide +kernel

private theorem w0112_0001 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 1=true := by decide +kernel

private theorem w0112_0002 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 2=true := by decide +kernel

private theorem w0112_0003 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 3=true := by decide +kernel

private theorem w0112_0004 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 4=true := by decide +kernel

private theorem w0112_0005 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 5=true := by decide +kernel

private theorem w0112_0006 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 6=true := by decide +kernel

private theorem w0112_0007 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 7=true := by decide +kernel

private theorem w0112_0008 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 8=true := by decide +kernel

private theorem w0112_0009 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 9=true := by decide +kernel

private theorem w0112_0010 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 10=true := by decide +kernel

private theorem w0112_0011 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 11=true := by decide +kernel

theorem batch0112_0000 : Machine.batch 11 0 Numbers.base0112 PriceData.ledger0112 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0112_0000) w0112_0001) w0112_0002) w0112_0003) w0112_0004) w0112_0005) w0112_0006) w0112_0007) w0112_0008) w0112_0009) w0112_0010) w0112_0011)

end Levine.BookPair.IntegerChecks
