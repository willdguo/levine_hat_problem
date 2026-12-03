import Levine.BookPairNumbers.Part060
import Levine.BookPairPriceData.Part060

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w5260_0000 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 0=true := by decide +kernel

private theorem w5260_0001 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 1=true := by decide +kernel

private theorem w5260_0002 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 2=true := by decide +kernel

private theorem w5260_0003 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 3=true := by decide +kernel

private theorem w5260_0004 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 4=true := by decide +kernel

private theorem w5260_0005 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 5=true := by decide +kernel

private theorem w5260_0006 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 6=true := by decide +kernel

private theorem w5260_0007 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 7=true := by decide +kernel

theorem batch5260_0000 : Machine.batch 9 0 Numbers.base5260 PriceData.ledger5260 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5260_0000) w5260_0001) w5260_0002) w5260_0003) w5260_0004) w5260_0005) w5260_0006) w5260_0007)

private theorem w4881_0000 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 0=true := by decide +kernel

private theorem w4881_0001 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 1=true := by decide +kernel

private theorem w4881_0002 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 2=true := by decide +kernel

private theorem w4881_0003 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 3=true := by decide +kernel

private theorem w4881_0004 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 4=true := by decide +kernel

private theorem w4881_0005 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 5=true := by decide +kernel

private theorem w4881_0006 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 6=true := by decide +kernel

private theorem w4881_0007 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 7=true := by decide +kernel

theorem batch4881_0000 : Machine.batch 9 0 Numbers.base4881 PriceData.ledger4881 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4881_0000) w4881_0001) w4881_0002) w4881_0003) w4881_0004) w4881_0005) w4881_0006) w4881_0007)

private theorem w4888_0000 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 0=true := by decide +kernel

private theorem w4888_0001 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 1=true := by decide +kernel

private theorem w4888_0002 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 2=true := by decide +kernel

private theorem w4888_0003 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 3=true := by decide +kernel

private theorem w4888_0004 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 4=true := by decide +kernel

private theorem w4888_0005 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 5=true := by decide +kernel

private theorem w4888_0006 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 6=true := by decide +kernel

private theorem w4888_0007 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 7=true := by decide +kernel

theorem batch4888_0000 : Machine.batch 9 0 Numbers.base4888 PriceData.ledger4888 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4888_0000) w4888_0001) w4888_0002) w4888_0003) w4888_0004) w4888_0005) w4888_0006) w4888_0007)

private theorem w5039_0000 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 0=true := by decide +kernel

private theorem w5039_0001 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 1=true := by decide +kernel

private theorem w5039_0002 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 2=true := by decide +kernel

private theorem w5039_0003 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 3=true := by decide +kernel

private theorem w5039_0004 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 4=true := by decide +kernel

private theorem w5039_0005 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 5=true := by decide +kernel

private theorem w5039_0006 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 6=true := by decide +kernel

private theorem w5039_0007 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 7=true := by decide +kernel

theorem batch5039_0000 : Machine.batch 9 0 Numbers.base5039 PriceData.ledger5039 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5039_0000) w5039_0001) w5039_0002) w5039_0003) w5039_0004) w5039_0005) w5039_0006) w5039_0007)

private theorem w5256_0000 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 0=true := by decide +kernel

private theorem w5256_0001 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 1=true := by decide +kernel

private theorem w5256_0002 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 2=true := by decide +kernel

private theorem w5256_0003 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 3=true := by decide +kernel

private theorem w5256_0004 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 4=true := by decide +kernel

private theorem w5256_0005 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 5=true := by decide +kernel

private theorem w5256_0006 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 6=true := by decide +kernel

private theorem w5256_0007 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 7=true := by decide +kernel

theorem batch5256_0000 : Machine.batch 9 0 Numbers.base5256 PriceData.ledger5256 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5256_0000) w5256_0001) w5256_0002) w5256_0003) w5256_0004) w5256_0005) w5256_0006) w5256_0007)

private theorem w5258_0000 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 0=true := by decide +kernel

private theorem w5258_0001 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 1=true := by decide +kernel

private theorem w5258_0002 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 2=true := by decide +kernel

private theorem w5258_0003 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 3=true := by decide +kernel

private theorem w5258_0004 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 4=true := by decide +kernel

private theorem w5258_0005 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 5=true := by decide +kernel

private theorem w5258_0006 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 6=true := by decide +kernel

private theorem w5258_0007 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 7=true := by decide +kernel

theorem batch5258_0000 : Machine.batch 9 0 Numbers.base5258 PriceData.ledger5258 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5258_0000) w5258_0001) w5258_0002) w5258_0003) w5258_0004) w5258_0005) w5258_0006) w5258_0007)

private theorem w4895_0000 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 0=true := by decide +kernel

private theorem w4895_0001 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 1=true := by decide +kernel

private theorem w4895_0002 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 2=true := by decide +kernel

private theorem w4895_0003 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 3=true := by decide +kernel

private theorem w4895_0004 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 4=true := by decide +kernel

private theorem w4895_0005 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 5=true := by decide +kernel

private theorem w4895_0006 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 6=true := by decide +kernel

private theorem w4895_0007 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 7=true := by decide +kernel

private theorem w4895_0008 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 8=true := by decide +kernel

theorem batch4895_0000 : Machine.batch 9 0 Numbers.base4895 PriceData.ledger4895 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4895_0000) w4895_0001) w4895_0002) w4895_0003) w4895_0004) w4895_0005) w4895_0006) w4895_0007) w4895_0008)

private theorem w5185_0000 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 0=true := by decide +kernel

private theorem w5185_0001 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 1=true := by decide +kernel

private theorem w5185_0002 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 2=true := by decide +kernel

private theorem w5185_0003 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 3=true := by decide +kernel

private theorem w5185_0004 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 4=true := by decide +kernel

private theorem w5185_0005 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 5=true := by decide +kernel

private theorem w5185_0006 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 6=true := by decide +kernel

private theorem w5185_0007 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 7=true := by decide +kernel

private theorem w5185_0008 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 8=true := by decide +kernel

theorem batch5185_0000 : Machine.batch 9 0 Numbers.base5185 PriceData.ledger5185 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5185_0000) w5185_0001) w5185_0002) w5185_0003) w5185_0004) w5185_0005) w5185_0006) w5185_0007) w5185_0008)

private theorem w5266_0000 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 0=true := by decide +kernel

private theorem w5266_0001 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 1=true := by decide +kernel

private theorem w5266_0002 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 2=true := by decide +kernel

private theorem w5266_0003 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 3=true := by decide +kernel

private theorem w5266_0004 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 4=true := by decide +kernel

private theorem w5266_0005 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 5=true := by decide +kernel

private theorem w5266_0006 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 6=true := by decide +kernel

private theorem w5266_0007 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 7=true := by decide +kernel

private theorem w5266_0008 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 8=true := by decide +kernel

theorem batch5266_0000 : Machine.batch 9 0 Numbers.base5266 PriceData.ledger5266 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5266_0000) w5266_0001) w5266_0002) w5266_0003) w5266_0004) w5266_0005) w5266_0006) w5266_0007) w5266_0008)

end Levine.BookPair.IntegerChecks
