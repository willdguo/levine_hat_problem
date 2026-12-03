import Levine.BookPairNumbers.Part046
import Levine.BookPairPriceData.Part046

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1134_0000 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 0=true := by decide +kernel

private theorem w1134_0001 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 1=true := by decide +kernel

private theorem w1134_0002 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 2=true := by decide +kernel

private theorem w1134_0003 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 3=true := by decide +kernel

private theorem w1134_0004 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 4=true := by decide +kernel

private theorem w1134_0005 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 5=true := by decide +kernel

private theorem w1134_0006 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 6=true := by decide +kernel

private theorem w1134_0007 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 7=true := by decide +kernel

theorem batch1134_0000 : Machine.batch 9 0 Numbers.base1134 PriceData.ledger1134 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1134_0000) w1134_0001) w1134_0002) w1134_0003) w1134_0004) w1134_0005) w1134_0006) w1134_0007)

private theorem w1216_0000 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 0=true := by decide +kernel

private theorem w1216_0001 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 1=true := by decide +kernel

private theorem w1216_0002 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 2=true := by decide +kernel

private theorem w1216_0003 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 3=true := by decide +kernel

private theorem w1216_0004 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 4=true := by decide +kernel

private theorem w1216_0005 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 5=true := by decide +kernel

private theorem w1216_0006 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 6=true := by decide +kernel

private theorem w1216_0007 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 7=true := by decide +kernel

theorem batch1216_0000 : Machine.batch 9 0 Numbers.base1216 PriceData.ledger1216 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1216_0000) w1216_0001) w1216_0002) w1216_0003) w1216_0004) w1216_0005) w1216_0006) w1216_0007)

private theorem w1133_0000 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 0=true := by decide +kernel

private theorem w1133_0001 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 1=true := by decide +kernel

private theorem w1133_0002 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 2=true := by decide +kernel

private theorem w1133_0003 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 3=true := by decide +kernel

private theorem w1133_0004 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 4=true := by decide +kernel

private theorem w1133_0005 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 5=true := by decide +kernel

private theorem w1133_0006 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 6=true := by decide +kernel

private theorem w1133_0007 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 7=true := by decide +kernel

private theorem w1133_0008 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 8=true := by decide +kernel

theorem batch1133_0000 : Machine.batch 9 0 Numbers.base1133 PriceData.ledger1133 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1133_0000) w1133_0001) w1133_0002) w1133_0003) w1133_0004) w1133_0005) w1133_0006) w1133_0007) w1133_0008)

private theorem w1215_0000 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 0=true := by decide +kernel

private theorem w1215_0001 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 1=true := by decide +kernel

private theorem w1215_0002 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 2=true := by decide +kernel

private theorem w1215_0003 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 3=true := by decide +kernel

private theorem w1215_0004 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 4=true := by decide +kernel

private theorem w1215_0005 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 5=true := by decide +kernel

private theorem w1215_0006 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 6=true := by decide +kernel

private theorem w1215_0007 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 7=true := by decide +kernel

private theorem w1215_0008 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 8=true := by decide +kernel

theorem batch1215_0000 : Machine.batch 9 0 Numbers.base1215 PriceData.ledger1215 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1215_0000) w1215_0001) w1215_0002) w1215_0003) w1215_0004) w1215_0005) w1215_0006) w1215_0007) w1215_0008)

private theorem w1164_0000 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 0=true := by decide +kernel

private theorem w1164_0001 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 1=true := by decide +kernel

private theorem w1164_0002 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 2=true := by decide +kernel

private theorem w1164_0003 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 3=true := by decide +kernel

private theorem w1164_0004 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 4=true := by decide +kernel

private theorem w1164_0005 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 5=true := by decide +kernel

private theorem w1164_0006 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 6=true := by decide +kernel

private theorem w1164_0007 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 7=true := by decide +kernel

private theorem w1164_0008 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 8=true := by decide +kernel

theorem batch1164_0000 : Machine.batch 9 0 Numbers.base1164 PriceData.ledger1164 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1164_0000) w1164_0001) w1164_0002) w1164_0003) w1164_0004) w1164_0005) w1164_0006) w1164_0007) w1164_0008)

private theorem w1137_0000 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 0=true := by decide +kernel

private theorem w1137_0001 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 1=true := by decide +kernel

private theorem w1137_0002 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 2=true := by decide +kernel

private theorem w1137_0003 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 3=true := by decide +kernel

private theorem w1137_0004 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 4=true := by decide +kernel

private theorem w1137_0005 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 5=true := by decide +kernel

private theorem w1137_0006 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 6=true := by decide +kernel

private theorem w1137_0007 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 7=true := by decide +kernel

private theorem w1137_0008 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 8=true := by decide +kernel

private theorem w1137_0009 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 9=true := by decide +kernel

theorem batch1137_0000 : Machine.batch 9 0 Numbers.base1137 PriceData.ledger1137 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1137_0000) w1137_0001) w1137_0002) w1137_0003) w1137_0004) w1137_0005) w1137_0006) w1137_0007) w1137_0008) w1137_0009)

private theorem w1203_0000 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 0=true := by decide +kernel

private theorem w1203_0001 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 1=true := by decide +kernel

private theorem w1203_0002 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 2=true := by decide +kernel

private theorem w1203_0003 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 3=true := by decide +kernel

private theorem w1203_0004 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 4=true := by decide +kernel

private theorem w1203_0005 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 5=true := by decide +kernel

private theorem w1203_0006 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 6=true := by decide +kernel

private theorem w1203_0007 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 7=true := by decide +kernel

private theorem w1203_0008 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 8=true := by decide +kernel

private theorem w1203_0009 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 9=true := by decide +kernel

theorem batch1203_0000 : Machine.batch 9 0 Numbers.base1203 PriceData.ledger1203 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1203_0000) w1203_0001) w1203_0002) w1203_0003) w1203_0004) w1203_0005) w1203_0006) w1203_0007) w1203_0008) w1203_0009)

private theorem w1141_0000 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 0=true := by decide +kernel

private theorem w1141_0001 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 1=true := by decide +kernel

private theorem w1141_0002 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 2=true := by decide +kernel

private theorem w1141_0003 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 3=true := by decide +kernel

private theorem w1141_0004 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 4=true := by decide +kernel

private theorem w1141_0005 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 5=true := by decide +kernel

private theorem w1141_0006 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 6=true := by decide +kernel

private theorem w1141_0007 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 7=true := by decide +kernel

private theorem w1141_0008 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 8=true := by decide +kernel

private theorem w1141_0009 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 9=true := by decide +kernel

theorem batch1141_0000 : Machine.batch 9 0 Numbers.base1141 PriceData.ledger1141 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1141_0000) w1141_0001) w1141_0002) w1141_0003) w1141_0004) w1141_0005) w1141_0006) w1141_0007) w1141_0008) w1141_0009)

end Levine.BookPair.IntegerChecks
