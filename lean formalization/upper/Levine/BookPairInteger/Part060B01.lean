import Levine.BookPairNumbers.Part060
import Levine.BookPairPriceData.Part060

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w5551_0000 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 0=true := by decide +kernel

private theorem w5551_0001 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 1=true := by decide +kernel

private theorem w5551_0002 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 2=true := by decide +kernel

private theorem w5551_0003 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 3=true := by decide +kernel

private theorem w5551_0004 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 4=true := by decide +kernel

private theorem w5551_0005 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 5=true := by decide +kernel

private theorem w5551_0006 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 6=true := by decide +kernel

private theorem w5551_0007 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 7=true := by decide +kernel

private theorem w5551_0008 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 8=true := by decide +kernel

theorem batch5551_0000 : Machine.batch 9 0 Numbers.base5551 PriceData.ledger5551 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5551_0000) w5551_0001) w5551_0002) w5551_0003) w5551_0004) w5551_0005) w5551_0006) w5551_0007) w5551_0008)

private theorem w5553_0000 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 0=true := by decide +kernel

private theorem w5553_0001 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 1=true := by decide +kernel

private theorem w5553_0002 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 2=true := by decide +kernel

private theorem w5553_0003 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 3=true := by decide +kernel

private theorem w5553_0004 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 4=true := by decide +kernel

private theorem w5553_0005 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 5=true := by decide +kernel

private theorem w5553_0006 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 6=true := by decide +kernel

private theorem w5553_0007 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 7=true := by decide +kernel

private theorem w5553_0008 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 8=true := by decide +kernel

theorem batch5553_0000 : Machine.batch 9 0 Numbers.base5553 PriceData.ledger5553 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5553_0000) w5553_0001) w5553_0002) w5553_0003) w5553_0004) w5553_0005) w5553_0006) w5553_0007) w5553_0008)

private theorem w5563_0000 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 0=true := by decide +kernel

private theorem w5563_0001 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 1=true := by decide +kernel

private theorem w5563_0002 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 2=true := by decide +kernel

private theorem w5563_0003 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 3=true := by decide +kernel

private theorem w5563_0004 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 4=true := by decide +kernel

private theorem w5563_0005 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 5=true := by decide +kernel

private theorem w5563_0006 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 6=true := by decide +kernel

private theorem w5563_0007 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 7=true := by decide +kernel

private theorem w5563_0008 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 8=true := by decide +kernel

theorem batch5563_0000 : Machine.batch 9 0 Numbers.base5563 PriceData.ledger5563 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5563_0000) w5563_0001) w5563_0002) w5563_0003) w5563_0004) w5563_0005) w5563_0006) w5563_0007) w5563_0008)

private theorem w5264_0000 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 0=true := by decide +kernel

private theorem w5264_0001 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 1=true := by decide +kernel

private theorem w5264_0002 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 2=true := by decide +kernel

private theorem w5264_0003 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 3=true := by decide +kernel

private theorem w5264_0004 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 4=true := by decide +kernel

private theorem w5264_0005 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 5=true := by decide +kernel

private theorem w5264_0006 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 6=true := by decide +kernel

private theorem w5264_0007 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 7=true := by decide +kernel

private theorem w5264_0008 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 8=true := by decide +kernel

theorem batch5264_0000 : Machine.batch 9 0 Numbers.base5264 PriceData.ledger5264 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5264_0000) w5264_0001) w5264_0002) w5264_0003) w5264_0004) w5264_0005) w5264_0006) w5264_0007) w5264_0008)

private theorem w5205_0000 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 0=true := by decide +kernel

private theorem w5205_0001 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 1=true := by decide +kernel

private theorem w5205_0002 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 2=true := by decide +kernel

private theorem w5205_0003 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 3=true := by decide +kernel

private theorem w5205_0004 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 4=true := by decide +kernel

private theorem w5205_0005 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 5=true := by decide +kernel

private theorem w5205_0006 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 6=true := by decide +kernel

private theorem w5205_0007 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 7=true := by decide +kernel

private theorem w5205_0008 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 8=true := by decide +kernel

theorem batch5205_0000 : Machine.batch 9 0 Numbers.base5205 PriceData.ledger5205 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5205_0000) w5205_0001) w5205_0002) w5205_0003) w5205_0004) w5205_0005) w5205_0006) w5205_0007) w5205_0008)

private theorem w4878_0000 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 0=true := by decide +kernel

private theorem w4878_0001 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 1=true := by decide +kernel

private theorem w4878_0002 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 2=true := by decide +kernel

private theorem w4878_0003 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 3=true := by decide +kernel

private theorem w4878_0004 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 4=true := by decide +kernel

private theorem w4878_0005 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 5=true := by decide +kernel

private theorem w4878_0006 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 6=true := by decide +kernel

private theorem w4878_0007 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 7=true := by decide +kernel

private theorem w4878_0008 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 8=true := by decide +kernel

private theorem w4878_0009 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 9=true := by decide +kernel

theorem batch4878_0000 : Machine.batch 10 0 Numbers.base4878 PriceData.ledger4878 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4878_0000) w4878_0001) w4878_0002) w4878_0003) w4878_0004) w4878_0005) w4878_0006) w4878_0007) w4878_0008) w4878_0009)

private theorem w5251_0000 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 0=true := by decide +kernel

private theorem w5251_0001 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 1=true := by decide +kernel

private theorem w5251_0002 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 2=true := by decide +kernel

private theorem w5251_0003 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 3=true := by decide +kernel

private theorem w5251_0004 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 4=true := by decide +kernel

private theorem w5251_0005 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 5=true := by decide +kernel

private theorem w5251_0006 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 6=true := by decide +kernel

private theorem w5251_0007 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 7=true := by decide +kernel

private theorem w5251_0008 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 8=true := by decide +kernel

private theorem w5251_0009 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 9=true := by decide +kernel

private theorem w5251_0010 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 10=true := by decide +kernel

private theorem w5251_0011 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 11=true := by decide +kernel

private theorem w5251_0012 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 12=true := by decide +kernel

theorem batch5251_0000 : Machine.batch 9 0 Numbers.base5251 PriceData.ledger5251 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5251_0000) w5251_0001) w5251_0002) w5251_0003) w5251_0004) w5251_0005) w5251_0006) w5251_0007) w5251_0008) w5251_0009) w5251_0010) w5251_0011) w5251_0012)

end Levine.BookPair.IntegerChecks
