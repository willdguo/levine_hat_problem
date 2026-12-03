import Levine.BookPairNumbers.Part071
import Levine.BookPairPriceData.Part071

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8221_0000 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 0=true := by decide +kernel

private theorem w8221_0001 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 1=true := by decide +kernel

private theorem w8221_0002 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 2=true := by decide +kernel

private theorem w8221_0003 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 3=true := by decide +kernel

private theorem w8221_0004 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 4=true := by decide +kernel

private theorem w8221_0005 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 5=true := by decide +kernel

private theorem w8221_0006 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 6=true := by decide +kernel

private theorem w8221_0007 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 7=true := by decide +kernel

private theorem w8221_0008 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 8=true := by decide +kernel

theorem batch8221_0000 : Machine.batch 8 1 Numbers.base8221 PriceData.ledger8221 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8221_0000) w8221_0001) w8221_0002) w8221_0003) w8221_0004) w8221_0005) w8221_0006) w8221_0007) w8221_0008)

private theorem w8180_0000 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 0=true := by decide +kernel

private theorem w8180_0001 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 1=true := by decide +kernel

private theorem w8180_0002 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 2=true := by decide +kernel

private theorem w8180_0003 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 3=true := by decide +kernel

private theorem w8180_0004 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 4=true := by decide +kernel

private theorem w8180_0005 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 5=true := by decide +kernel

private theorem w8180_0006 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 6=true := by decide +kernel

private theorem w8180_0007 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 7=true := by decide +kernel

private theorem w8180_0008 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 8=true := by decide +kernel

private theorem w8180_0009 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 9=true := by decide +kernel

theorem batch8180_0000 : Machine.batch 10 1 Numbers.base8180 PriceData.ledger8180 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8180_0000) w8180_0001) w8180_0002) w8180_0003) w8180_0004) w8180_0005) w8180_0006) w8180_0007) w8180_0008) w8180_0009)

private theorem w8206_0000 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 0=true := by decide +kernel

private theorem w8206_0001 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 1=true := by decide +kernel

private theorem w8206_0002 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 2=true := by decide +kernel

private theorem w8206_0003 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 3=true := by decide +kernel

private theorem w8206_0004 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 4=true := by decide +kernel

private theorem w8206_0005 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 5=true := by decide +kernel

private theorem w8206_0006 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 6=true := by decide +kernel

private theorem w8206_0007 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 7=true := by decide +kernel

private theorem w8206_0008 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 8=true := by decide +kernel

private theorem w8206_0009 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 9=true := by decide +kernel

theorem batch8206_0000 : Machine.batch 10 1 Numbers.base8206 PriceData.ledger8206 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8206_0000) w8206_0001) w8206_0002) w8206_0003) w8206_0004) w8206_0005) w8206_0006) w8206_0007) w8206_0008) w8206_0009)

private theorem w8210_0000 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 0=true := by decide +kernel

private theorem w8210_0001 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 1=true := by decide +kernel

private theorem w8210_0002 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 2=true := by decide +kernel

private theorem w8210_0003 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 3=true := by decide +kernel

private theorem w8210_0004 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 4=true := by decide +kernel

private theorem w8210_0005 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 5=true := by decide +kernel

private theorem w8210_0006 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 6=true := by decide +kernel

private theorem w8210_0007 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 7=true := by decide +kernel

private theorem w8210_0008 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 8=true := by decide +kernel

private theorem w8210_0009 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 9=true := by decide +kernel

theorem batch8210_0000 : Machine.batch 10 1 Numbers.base8210 PriceData.ledger8210 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8210_0000) w8210_0001) w8210_0002) w8210_0003) w8210_0004) w8210_0005) w8210_0006) w8210_0007) w8210_0008) w8210_0009)

private theorem w8218_0000 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 0=true := by decide +kernel

private theorem w8218_0001 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 1=true := by decide +kernel

private theorem w8218_0002 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 2=true := by decide +kernel

private theorem w8218_0003 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 3=true := by decide +kernel

private theorem w8218_0004 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 4=true := by decide +kernel

private theorem w8218_0005 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 5=true := by decide +kernel

private theorem w8218_0006 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 6=true := by decide +kernel

private theorem w8218_0007 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 7=true := by decide +kernel

private theorem w8218_0008 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 8=true := by decide +kernel

private theorem w8218_0009 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 9=true := by decide +kernel

theorem batch8218_0000 : Machine.batch 10 1 Numbers.base8218 PriceData.ledger8218 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8218_0000) w8218_0001) w8218_0002) w8218_0003) w8218_0004) w8218_0005) w8218_0006) w8218_0007) w8218_0008) w8218_0009)

private theorem w8220_0000 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 0=true := by decide +kernel

private theorem w8220_0001 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 1=true := by decide +kernel

private theorem w8220_0002 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 2=true := by decide +kernel

private theorem w8220_0003 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 3=true := by decide +kernel

private theorem w8220_0004 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 4=true := by decide +kernel

private theorem w8220_0005 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 5=true := by decide +kernel

private theorem w8220_0006 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 6=true := by decide +kernel

private theorem w8220_0007 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 7=true := by decide +kernel

private theorem w8220_0008 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 8=true := by decide +kernel

private theorem w8220_0009 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 9=true := by decide +kernel

theorem batch8220_0000 : Machine.batch 10 1 Numbers.base8220 PriceData.ledger8220 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8220_0000) w8220_0001) w8220_0002) w8220_0003) w8220_0004) w8220_0005) w8220_0006) w8220_0007) w8220_0008) w8220_0009)

private theorem w8191_0000 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 0=true := by decide +kernel

private theorem w8191_0001 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 1=true := by decide +kernel

private theorem w8191_0002 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 2=true := by decide +kernel

private theorem w8191_0003 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 3=true := by decide +kernel

private theorem w8191_0004 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 4=true := by decide +kernel

private theorem w8191_0005 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 5=true := by decide +kernel

private theorem w8191_0006 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 6=true := by decide +kernel

private theorem w8191_0007 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 7=true := by decide +kernel

private theorem w8191_0008 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 8=true := by decide +kernel

private theorem w8191_0009 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 9=true := by decide +kernel

private theorem w8191_0010 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 10=true := by decide +kernel

private theorem w8191_0011 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 11=true := by decide +kernel

theorem batch8191_0000 : Machine.batch 9 1 Numbers.base8191 PriceData.ledger8191 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8191_0000) w8191_0001) w8191_0002) w8191_0003) w8191_0004) w8191_0005) w8191_0006) w8191_0007) w8191_0008) w8191_0009) w8191_0010) w8191_0011)

end Levine.BookPair.IntegerChecks
