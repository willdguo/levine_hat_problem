import Levine.BookPairNumbers.Part048
import Levine.BookPairPriceData.Part048

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1354_0000 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 0=true := by decide +kernel

private theorem w1354_0001 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 1=true := by decide +kernel

private theorem w1354_0002 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 2=true := by decide +kernel

private theorem w1354_0003 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 3=true := by decide +kernel

private theorem w1354_0004 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 4=true := by decide +kernel

private theorem w1354_0005 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 5=true := by decide +kernel

private theorem w1354_0006 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 6=true := by decide +kernel

private theorem w1354_0007 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 7=true := by decide +kernel

theorem batch1354_0000 : Machine.batch 8 0 Numbers.base1354 PriceData.ledger1354 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1354_0000) w1354_0001) w1354_0002) w1354_0003) w1354_0004) w1354_0005) w1354_0006) w1354_0007)

private theorem w1332_0000 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 0=true := by decide +kernel

private theorem w1332_0001 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 1=true := by decide +kernel

private theorem w1332_0002 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 2=true := by decide +kernel

private theorem w1332_0003 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 3=true := by decide +kernel

private theorem w1332_0004 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 4=true := by decide +kernel

private theorem w1332_0005 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 5=true := by decide +kernel

private theorem w1332_0006 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 6=true := by decide +kernel

private theorem w1332_0007 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 7=true := by decide +kernel

theorem batch1332_0000 : Machine.batch 8 0 Numbers.base1332 PriceData.ledger1332 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1332_0000) w1332_0001) w1332_0002) w1332_0003) w1332_0004) w1332_0005) w1332_0006) w1332_0007)

private theorem w1356_0000 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 0=true := by decide +kernel

private theorem w1356_0001 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 1=true := by decide +kernel

private theorem w1356_0002 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 2=true := by decide +kernel

private theorem w1356_0003 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 3=true := by decide +kernel

private theorem w1356_0004 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 4=true := by decide +kernel

private theorem w1356_0005 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 5=true := by decide +kernel

private theorem w1356_0006 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 6=true := by decide +kernel

private theorem w1356_0007 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 7=true := by decide +kernel

theorem batch1356_0000 : Machine.batch 8 0 Numbers.base1356 PriceData.ledger1356 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1356_0000) w1356_0001) w1356_0002) w1356_0003) w1356_0004) w1356_0005) w1356_0006) w1356_0007)

private theorem w1327_0000 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 0=true := by decide +kernel

private theorem w1327_0001 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 1=true := by decide +kernel

private theorem w1327_0002 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 2=true := by decide +kernel

private theorem w1327_0003 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 3=true := by decide +kernel

private theorem w1327_0004 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 4=true := by decide +kernel

private theorem w1327_0005 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 5=true := by decide +kernel

private theorem w1327_0006 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 6=true := by decide +kernel

private theorem w1327_0007 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 7=true := by decide +kernel

private theorem w1327_0008 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 8=true := by decide +kernel

theorem batch1327_0000 : Machine.batch 9 0 Numbers.base1327 PriceData.ledger1327 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1327_0000) w1327_0001) w1327_0002) w1327_0003) w1327_0004) w1327_0005) w1327_0006) w1327_0007) w1327_0008)

private theorem w1349_0000 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 0=true := by decide +kernel

private theorem w1349_0001 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 1=true := by decide +kernel

private theorem w1349_0002 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 2=true := by decide +kernel

private theorem w1349_0003 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 3=true := by decide +kernel

private theorem w1349_0004 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 4=true := by decide +kernel

private theorem w1349_0005 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 5=true := by decide +kernel

private theorem w1349_0006 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 6=true := by decide +kernel

private theorem w1349_0007 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 7=true := by decide +kernel

private theorem w1349_0008 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 8=true := by decide +kernel

theorem batch1349_0000 : Machine.batch 9 0 Numbers.base1349 PriceData.ledger1349 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1349_0000) w1349_0001) w1349_0002) w1349_0003) w1349_0004) w1349_0005) w1349_0006) w1349_0007) w1349_0008)

private theorem w1331_0000 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 0=true := by decide +kernel

private theorem w1331_0001 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 1=true := by decide +kernel

private theorem w1331_0002 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 2=true := by decide +kernel

private theorem w1331_0003 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 3=true := by decide +kernel

private theorem w1331_0004 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 4=true := by decide +kernel

private theorem w1331_0005 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 5=true := by decide +kernel

private theorem w1331_0006 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 6=true := by decide +kernel

private theorem w1331_0007 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 7=true := by decide +kernel

private theorem w1331_0008 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 8=true := by decide +kernel

private theorem w1331_0009 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 9=true := by decide +kernel

theorem batch1331_0000 : Machine.batch 9 0 Numbers.base1331 PriceData.ledger1331 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1331_0000) w1331_0001) w1331_0002) w1331_0003) w1331_0004) w1331_0005) w1331_0006) w1331_0007) w1331_0008) w1331_0009)

private theorem w1353_0000 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 0=true := by decide +kernel

private theorem w1353_0001 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 1=true := by decide +kernel

private theorem w1353_0002 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 2=true := by decide +kernel

private theorem w1353_0003 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 3=true := by decide +kernel

private theorem w1353_0004 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 4=true := by decide +kernel

private theorem w1353_0005 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 5=true := by decide +kernel

private theorem w1353_0006 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 6=true := by decide +kernel

private theorem w1353_0007 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 7=true := by decide +kernel

private theorem w1353_0008 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 8=true := by decide +kernel

private theorem w1353_0009 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 9=true := by decide +kernel

theorem batch1353_0000 : Machine.batch 9 0 Numbers.base1353 PriceData.ledger1353 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1353_0000) w1353_0001) w1353_0002) w1353_0003) w1353_0004) w1353_0005) w1353_0006) w1353_0007) w1353_0008) w1353_0009)

private theorem w1318_0000 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 0=true := by decide +kernel

private theorem w1318_0001 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 1=true := by decide +kernel

private theorem w1318_0002 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 2=true := by decide +kernel

private theorem w1318_0003 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 3=true := by decide +kernel

private theorem w1318_0004 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 4=true := by decide +kernel

private theorem w1318_0005 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 5=true := by decide +kernel

private theorem w1318_0006 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 6=true := by decide +kernel

private theorem w1318_0007 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 7=true := by decide +kernel

private theorem w1318_0008 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 8=true := by decide +kernel

private theorem w1318_0009 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 9=true := by decide +kernel

theorem batch1318_0000 : Machine.batch 9 0 Numbers.base1318 PriceData.ledger1318 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1318_0000) w1318_0001) w1318_0002) w1318_0003) w1318_0004) w1318_0005) w1318_0006) w1318_0007) w1318_0008) w1318_0009)

end Levine.BookPair.IntegerChecks
