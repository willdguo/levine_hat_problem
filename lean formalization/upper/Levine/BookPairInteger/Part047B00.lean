import Levine.BookPairNumbers.Part047
import Levine.BookPairPriceData.Part047

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1317_0000 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 0=true := by decide +kernel

private theorem w1317_0001 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 1=true := by decide +kernel

private theorem w1317_0002 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 2=true := by decide +kernel

private theorem w1317_0003 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 3=true := by decide +kernel

private theorem w1317_0004 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 4=true := by decide +kernel

private theorem w1317_0005 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 5=true := by decide +kernel

private theorem w1317_0006 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 6=true := by decide +kernel

private theorem w1317_0007 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 7=true := by decide +kernel

theorem batch1317_0000 : Machine.batch 8 0 Numbers.base1317 PriceData.ledger1317 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1317_0000) w1317_0001) w1317_0002) w1317_0003) w1317_0004) w1317_0005) w1317_0006) w1317_0007)

private theorem w1271_0000 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 0=true := by decide +kernel

private theorem w1271_0001 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 1=true := by decide +kernel

private theorem w1271_0002 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 2=true := by decide +kernel

private theorem w1271_0003 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 3=true := by decide +kernel

private theorem w1271_0004 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 4=true := by decide +kernel

private theorem w1271_0005 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 5=true := by decide +kernel

private theorem w1271_0006 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 6=true := by decide +kernel

private theorem w1271_0007 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 7=true := by decide +kernel

private theorem w1271_0008 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 8=true := by decide +kernel

theorem batch1271_0000 : Machine.batch 9 0 Numbers.base1271 PriceData.ledger1271 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1271_0000) w1271_0001) w1271_0002) w1271_0003) w1271_0004) w1271_0005) w1271_0006) w1271_0007) w1271_0008)

private theorem w1236_0000 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 0=true := by decide +kernel

private theorem w1236_0001 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 1=true := by decide +kernel

private theorem w1236_0002 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 2=true := by decide +kernel

private theorem w1236_0003 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 3=true := by decide +kernel

private theorem w1236_0004 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 4=true := by decide +kernel

private theorem w1236_0005 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 5=true := by decide +kernel

private theorem w1236_0006 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 6=true := by decide +kernel

private theorem w1236_0007 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 7=true := by decide +kernel

private theorem w1236_0008 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 8=true := by decide +kernel

private theorem w1236_0009 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 9=true := by decide +kernel

theorem batch1236_0000 : Machine.batch 9 0 Numbers.base1236 PriceData.ledger1236 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1236_0000) w1236_0001) w1236_0002) w1236_0003) w1236_0004) w1236_0005) w1236_0006) w1236_0007) w1236_0008) w1236_0009)

private theorem w1229_0000 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 0=true := by decide +kernel

private theorem w1229_0001 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 1=true := by decide +kernel

private theorem w1229_0002 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 2=true := by decide +kernel

private theorem w1229_0003 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 3=true := by decide +kernel

private theorem w1229_0004 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 4=true := by decide +kernel

private theorem w1229_0005 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 5=true := by decide +kernel

private theorem w1229_0006 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 6=true := by decide +kernel

private theorem w1229_0007 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 7=true := by decide +kernel

private theorem w1229_0008 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 8=true := by decide +kernel

private theorem w1229_0009 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 9=true := by decide +kernel

theorem batch1229_0000 : Machine.batch 9 0 Numbers.base1229 PriceData.ledger1229 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1229_0000) w1229_0001) w1229_0002) w1229_0003) w1229_0004) w1229_0005) w1229_0006) w1229_0007) w1229_0008) w1229_0009)

private theorem w1244_0000 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 0=true := by decide +kernel

private theorem w1244_0001 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 1=true := by decide +kernel

private theorem w1244_0002 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 2=true := by decide +kernel

private theorem w1244_0003 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 3=true := by decide +kernel

private theorem w1244_0004 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 4=true := by decide +kernel

private theorem w1244_0005 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 5=true := by decide +kernel

private theorem w1244_0006 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 6=true := by decide +kernel

private theorem w1244_0007 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 7=true := by decide +kernel

private theorem w1244_0008 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 8=true := by decide +kernel

private theorem w1244_0009 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 9=true := by decide +kernel

theorem batch1244_0000 : Machine.batch 9 0 Numbers.base1244 PriceData.ledger1244 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1244_0000) w1244_0001) w1244_0002) w1244_0003) w1244_0004) w1244_0005) w1244_0006) w1244_0007) w1244_0008) w1244_0009)

private theorem w1267_0000 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 0=true := by decide +kernel

private theorem w1267_0001 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 1=true := by decide +kernel

private theorem w1267_0002 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 2=true := by decide +kernel

private theorem w1267_0003 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 3=true := by decide +kernel

private theorem w1267_0004 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 4=true := by decide +kernel

private theorem w1267_0005 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 5=true := by decide +kernel

private theorem w1267_0006 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 6=true := by decide +kernel

private theorem w1267_0007 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 7=true := by decide +kernel

private theorem w1267_0008 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 8=true := by decide +kernel

private theorem w1267_0009 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 9=true := by decide +kernel

theorem batch1267_0000 : Machine.batch 9 0 Numbers.base1267 PriceData.ledger1267 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1267_0000) w1267_0001) w1267_0002) w1267_0003) w1267_0004) w1267_0005) w1267_0006) w1267_0007) w1267_0008) w1267_0009)

private theorem w1242_0000 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 0=true := by decide +kernel

private theorem w1242_0001 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 1=true := by decide +kernel

private theorem w1242_0002 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 2=true := by decide +kernel

private theorem w1242_0003 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 3=true := by decide +kernel

private theorem w1242_0004 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 4=true := by decide +kernel

private theorem w1242_0005 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 5=true := by decide +kernel

private theorem w1242_0006 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 6=true := by decide +kernel

private theorem w1242_0007 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 7=true := by decide +kernel

private theorem w1242_0008 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 8=true := by decide +kernel

private theorem w1242_0009 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 9=true := by decide +kernel

private theorem w1242_0010 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 10=true := by decide +kernel

theorem batch1242_0000 : Machine.batch 9 0 Numbers.base1242 PriceData.ledger1242 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1242_0000) w1242_0001) w1242_0002) w1242_0003) w1242_0004) w1242_0005) w1242_0006) w1242_0007) w1242_0008) w1242_0009) w1242_0010)

end Levine.BookPair.IntegerChecks
