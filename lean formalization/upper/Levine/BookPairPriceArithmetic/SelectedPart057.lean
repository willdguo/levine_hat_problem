import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part048B00
import Levine.BookPairInteger.Part048B01
import Levine.BookPairInteger.Part048B02
import Levine.BookPairInteger.Part048B03
import Levine.BookPairInteger.Part049B00
import Levine.BookPairInteger.Part049B01
import Levine.BookPairInteger.Part049B02
import Levine.BookPairInteger.Part049B03
import Levine.BookPairInteger.Part050B00
import Levine.BookPairInteger.Part050B01
import Levine.BookPairInteger.Part050B02
import Levine.BookPairInteger.Part050B03
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1318 : (catalogue 1318).count=9 ∧ (catalogue 1318).axis=0 ∧
    Numbers.base1318=Block.rawMatrix (catalogue 1318).count (catalogue 1318) := by decide +kernel

private theorem windows1318_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1318) PriceData.ledger1318 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1318) PriceData.ledger1318 9 0 Numbers.base1318
    (core1318).1 (core1318).2.1 (core1318).2.2 96 0 10 IntegerChecks.batch1318_0000 k

theorem numeric1318 (i : Fin PriceData.ledger1318.ticketCount) :
    Supported (catalogue 1318) (PriceData.ledger1318.ticket i).terms
      (PriceData.ledger1318.ticket i).price (PriceData.ledger1318.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1318_0000 k

private theorem core1327 : (catalogue 1327).count=9 ∧ (catalogue 1327).axis=0 ∧
    Numbers.base1327=Block.rawMatrix (catalogue 1327).count (catalogue 1327) := by decide +kernel

private theorem windows1327_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 1327) PriceData.ledger1327 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1327) PriceData.ledger1327 9 0 Numbers.base1327
    (core1327).1 (core1327).2.1 (core1327).2.2 96 0 9 IntegerChecks.batch1327_0000 k

theorem numeric1327 (i : Fin PriceData.ledger1327.ticketCount) :
    Supported (catalogue 1327) (PriceData.ledger1327.ticket i).terms
      (PriceData.ledger1327.ticket i).price (PriceData.ledger1327.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1327_0000 k

private theorem core1330 : (catalogue 1330).count=8 ∧ (catalogue 1330).axis=0 ∧
    Numbers.base1330=Block.rawMatrix (catalogue 1330).count (catalogue 1330) := by decide +kernel

private theorem windows1330_0000 (k : Fin 33) :
    Arithmetic.window (catalogue 1330) PriceData.ledger1330 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1330) PriceData.ledger1330 8 0 Numbers.base1330
    (core1330).1 (core1330).2.1 (core1330).2.2 96 0 33 IntegerChecks.batch1330_0000 k

theorem numeric1330 (i : Fin PriceData.ledger1330.ticketCount) :
    Supported (catalogue 1330) (PriceData.ledger1330.ticket i).terms
      (PriceData.ledger1330.ticket i).price (PriceData.ledger1330.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 33 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1330_0000 k

private theorem core1331 : (catalogue 1331).count=9 ∧ (catalogue 1331).axis=0 ∧
    Numbers.base1331=Block.rawMatrix (catalogue 1331).count (catalogue 1331) := by decide +kernel

private theorem windows1331_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1331) PriceData.ledger1331 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1331) PriceData.ledger1331 9 0 Numbers.base1331
    (core1331).1 (core1331).2.1 (core1331).2.2 96 0 10 IntegerChecks.batch1331_0000 k

theorem numeric1331 (i : Fin PriceData.ledger1331.ticketCount) :
    Supported (catalogue 1331) (PriceData.ledger1331.ticket i).terms
      (PriceData.ledger1331.ticket i).price (PriceData.ledger1331.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1331_0000 k

private theorem core1332 : (catalogue 1332).count=8 ∧ (catalogue 1332).axis=0 ∧
    Numbers.base1332=Block.rawMatrix (catalogue 1332).count (catalogue 1332) := by decide +kernel

private theorem windows1332_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 1332) PriceData.ledger1332 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1332) PriceData.ledger1332 8 0 Numbers.base1332
    (core1332).1 (core1332).2.1 (core1332).2.2 96 0 8 IntegerChecks.batch1332_0000 k

theorem numeric1332 (i : Fin PriceData.ledger1332.ticketCount) :
    Supported (catalogue 1332) (PriceData.ledger1332.ticket i).terms
      (PriceData.ledger1332.ticket i).price (PriceData.ledger1332.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1332_0000 k

private theorem core1335 : (catalogue 1335).count=9 ∧ (catalogue 1335).axis=0 ∧
    Numbers.base1335=Block.rawMatrix (catalogue 1335).count (catalogue 1335) := by decide +kernel

private theorem windows1335_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1335) PriceData.ledger1335 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1335) PriceData.ledger1335 9 0 Numbers.base1335
    (core1335).1 (core1335).2.1 (core1335).2.2 96 0 11 IntegerChecks.batch1335_0000 k

theorem numeric1335 (i : Fin PriceData.ledger1335.ticketCount) :
    Supported (catalogue 1335) (PriceData.ledger1335.ticket i).terms
      (PriceData.ledger1335.ticket i).price (PriceData.ledger1335.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1335_0000 k

private theorem core1345 : (catalogue 1345).count=8 ∧ (catalogue 1345).axis=0 ∧
    Numbers.base1345=Block.rawMatrix (catalogue 1345).count (catalogue 1345) := by decide +kernel

private theorem windows1345_0000 (k : Fin 28) :
    Arithmetic.window (catalogue 1345) PriceData.ledger1345 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1345) PriceData.ledger1345 8 0 Numbers.base1345
    (core1345).1 (core1345).2.1 (core1345).2.2 96 0 28 IntegerChecks.batch1345_0000 k

theorem numeric1345 (i : Fin PriceData.ledger1345.ticketCount) :
    Supported (catalogue 1345) (PriceData.ledger1345.ticket i).terms
      (PriceData.ledger1345.ticket i).price (PriceData.ledger1345.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 28 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1345_0000 k

private theorem core1346 : (catalogue 1346).count=9 ∧ (catalogue 1346).axis=0 ∧
    Numbers.base1346=Block.rawMatrix (catalogue 1346).count (catalogue 1346) := by decide +kernel

private theorem windows1346_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1346) PriceData.ledger1346 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1346) PriceData.ledger1346 9 0 Numbers.base1346
    (core1346).1 (core1346).2.1 (core1346).2.2 96 0 13 IntegerChecks.batch1346_0000 k

theorem numeric1346 (i : Fin PriceData.ledger1346.ticketCount) :
    Supported (catalogue 1346) (PriceData.ledger1346.ticket i).terms
      (PriceData.ledger1346.ticket i).price (PriceData.ledger1346.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1346_0000 k

private theorem core1349 : (catalogue 1349).count=9 ∧ (catalogue 1349).axis=0 ∧
    Numbers.base1349=Block.rawMatrix (catalogue 1349).count (catalogue 1349) := by decide +kernel

private theorem windows1349_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 1349) PriceData.ledger1349 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1349) PriceData.ledger1349 9 0 Numbers.base1349
    (core1349).1 (core1349).2.1 (core1349).2.2 96 0 9 IntegerChecks.batch1349_0000 k

theorem numeric1349 (i : Fin PriceData.ledger1349.ticketCount) :
    Supported (catalogue 1349) (PriceData.ledger1349.ticket i).terms
      (PriceData.ledger1349.ticket i).price (PriceData.ledger1349.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1349_0000 k

private theorem core1352 : (catalogue 1352).count=8 ∧ (catalogue 1352).axis=0 ∧
    Numbers.base1352=Block.rawMatrix (catalogue 1352).count (catalogue 1352) := by decide +kernel

private theorem windows1352_0000 (k : Fin 33) :
    Arithmetic.window (catalogue 1352) PriceData.ledger1352 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1352) PriceData.ledger1352 8 0 Numbers.base1352
    (core1352).1 (core1352).2.1 (core1352).2.2 96 0 33 IntegerChecks.batch1352_0000 k

theorem numeric1352 (i : Fin PriceData.ledger1352.ticketCount) :
    Supported (catalogue 1352) (PriceData.ledger1352.ticket i).terms
      (PriceData.ledger1352.ticket i).price (PriceData.ledger1352.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 33 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1352_0000 k

private theorem core1353 : (catalogue 1353).count=9 ∧ (catalogue 1353).axis=0 ∧
    Numbers.base1353=Block.rawMatrix (catalogue 1353).count (catalogue 1353) := by decide +kernel

private theorem windows1353_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1353) PriceData.ledger1353 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1353) PriceData.ledger1353 9 0 Numbers.base1353
    (core1353).1 (core1353).2.1 (core1353).2.2 96 0 10 IntegerChecks.batch1353_0000 k

theorem numeric1353 (i : Fin PriceData.ledger1353.ticketCount) :
    Supported (catalogue 1353) (PriceData.ledger1353.ticket i).terms
      (PriceData.ledger1353.ticket i).price (PriceData.ledger1353.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1353_0000 k

private theorem core1354 : (catalogue 1354).count=8 ∧ (catalogue 1354).axis=0 ∧
    Numbers.base1354=Block.rawMatrix (catalogue 1354).count (catalogue 1354) := by decide +kernel

private theorem windows1354_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 1354) PriceData.ledger1354 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1354) PriceData.ledger1354 8 0 Numbers.base1354
    (core1354).1 (core1354).2.1 (core1354).2.2 96 0 8 IntegerChecks.batch1354_0000 k

theorem numeric1354 (i : Fin PriceData.ledger1354.ticketCount) :
    Supported (catalogue 1354) (PriceData.ledger1354.ticket i).terms
      (PriceData.ledger1354.ticket i).price (PriceData.ledger1354.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1354_0000 k

private theorem core1356 : (catalogue 1356).count=8 ∧ (catalogue 1356).axis=0 ∧
    Numbers.base1356=Block.rawMatrix (catalogue 1356).count (catalogue 1356) := by decide +kernel

private theorem windows1356_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 1356) PriceData.ledger1356 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1356) PriceData.ledger1356 8 0 Numbers.base1356
    (core1356).1 (core1356).2.1 (core1356).2.2 96 0 8 IntegerChecks.batch1356_0000 k

theorem numeric1356 (i : Fin PriceData.ledger1356.ticketCount) :
    Supported (catalogue 1356) (PriceData.ledger1356.ticket i).terms
      (PriceData.ledger1356.ticket i).price (PriceData.ledger1356.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1356_0000 k

private theorem core1360 : (catalogue 1360).count=9 ∧ (catalogue 1360).axis=0 ∧
    Numbers.base1360=Block.rawMatrix (catalogue 1360).count (catalogue 1360) := by decide +kernel

private theorem windows1360_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1360) PriceData.ledger1360 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1360) PriceData.ledger1360 9 0 Numbers.base1360
    (core1360).1 (core1360).2.1 (core1360).2.2 96 0 10 IntegerChecks.batch1360_0000 k

theorem numeric1360 (i : Fin PriceData.ledger1360.ticketCount) :
    Supported (catalogue 1360) (PriceData.ledger1360.ticket i).terms
      (PriceData.ledger1360.ticket i).price (PriceData.ledger1360.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1360_0000 k

private theorem core1367 : (catalogue 1367).count=9 ∧ (catalogue 1367).axis=0 ∧
    Numbers.base1367=Block.rawMatrix (catalogue 1367).count (catalogue 1367) := by decide +kernel

private theorem windows1367_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1367) PriceData.ledger1367 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1367) PriceData.ledger1367 9 0 Numbers.base1367
    (core1367).1 (core1367).2.1 (core1367).2.2 96 0 11 IntegerChecks.batch1367_0000 k

theorem numeric1367 (i : Fin PriceData.ledger1367.ticketCount) :
    Supported (catalogue 1367) (PriceData.ledger1367.ticket i).terms
      (PriceData.ledger1367.ticket i).price (PriceData.ledger1367.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1367_0000 k

private theorem core1376 : (catalogue 1376).count=10 ∧ (catalogue 1376).axis=0 ∧
    Numbers.base1376=Block.rawMatrix (catalogue 1376).count (catalogue 1376) := by decide +kernel

private theorem windows1376_0000 (k : Fin 51) :
    Arithmetic.window (catalogue 1376) PriceData.ledger1376 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1376) PriceData.ledger1376 10 0 Numbers.base1376
    (core1376).1 (core1376).2.1 (core1376).2.2 96 0 51 IntegerChecks.batch1376_0000 k

theorem numeric1376 (i : Fin PriceData.ledger1376.ticketCount) :
    Supported (catalogue 1376) (PriceData.ledger1376.ticket i).terms
      (PriceData.ledger1376.ticket i).price (PriceData.ledger1376.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 51 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1376_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1377 : (catalogue 1377).count=11 ∧ (catalogue 1377).axis=0 ∧
    Numbers.base1377=Block.rawMatrix (catalogue 1377).count (catalogue 1377) := by decide +kernel

private theorem windows1377_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1377) PriceData.ledger1377 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1377) PriceData.ledger1377 11 0 Numbers.base1377
    (core1377).1 (core1377).2.1 (core1377).2.2 96 0 14 IntegerChecks.batch1377_0000 k

theorem numeric1377 (i : Fin PriceData.ledger1377.ticketCount) :
    Supported (catalogue 1377) (PriceData.ledger1377.ticket i).terms
      (PriceData.ledger1377.ticket i).price (PriceData.ledger1377.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1377_0000 k

private theorem core1378 : (catalogue 1378).count=10 ∧ (catalogue 1378).axis=0 ∧
    Numbers.base1378=Block.rawMatrix (catalogue 1378).count (catalogue 1378) := by decide +kernel

private theorem windows1378_0000 (k : Fin 95) :
    Arithmetic.window (catalogue 1378) PriceData.ledger1378 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1378) PriceData.ledger1378 10 0 Numbers.base1378
    (core1378).1 (core1378).2.1 (core1378).2.2 96 0 95 IntegerChecks.batch1378_0000 k

theorem numeric1378 (i : Fin PriceData.ledger1378.ticketCount) :
    Supported (catalogue 1378) (PriceData.ledger1378.ticket i).terms
      (PriceData.ledger1378.ticket i).price (PriceData.ledger1378.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 95 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1378_0000 k

private theorem core1379 : (catalogue 1379).count=11 ∧ (catalogue 1379).axis=0 ∧
    Numbers.base1379=Block.rawMatrix (catalogue 1379).count (catalogue 1379) := by decide +kernel

private theorem windows1379_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1379) PriceData.ledger1379 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1379) PriceData.ledger1379 11 0 Numbers.base1379
    (core1379).1 (core1379).2.1 (core1379).2.2 96 0 14 IntegerChecks.batch1379_0000 k

theorem numeric1379 (i : Fin PriceData.ledger1379.ticketCount) :
    Supported (catalogue 1379) (PriceData.ledger1379.ticket i).terms
      (PriceData.ledger1379.ticket i).price (PriceData.ledger1379.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1379_0000 k

private theorem core1380 : (catalogue 1380).count=11 ∧ (catalogue 1380).axis=0 ∧
    Numbers.base1380=Block.rawMatrix (catalogue 1380).count (catalogue 1380) := by decide +kernel

private theorem windows1380_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1380) PriceData.ledger1380 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1380) PriceData.ledger1380 11 0 Numbers.base1380
    (core1380).1 (core1380).2.1 (core1380).2.2 96 0 14 IntegerChecks.batch1380_0000 k

theorem numeric1380 (i : Fin PriceData.ledger1380.ticketCount) :
    Supported (catalogue 1380) (PriceData.ledger1380.ticket i).terms
      (PriceData.ledger1380.ticket i).price (PriceData.ledger1380.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1380_0000 k

private theorem core1381 : (catalogue 1381).count=11 ∧ (catalogue 1381).axis=0 ∧
    Numbers.base1381=Block.rawMatrix (catalogue 1381).count (catalogue 1381) := by decide +kernel

private theorem windows1381_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1381) PriceData.ledger1381 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1381) PriceData.ledger1381 11 0 Numbers.base1381
    (core1381).1 (core1381).2.1 (core1381).2.2 96 0 14 IntegerChecks.batch1381_0000 k

theorem numeric1381 (i : Fin PriceData.ledger1381.ticketCount) :
    Supported (catalogue 1381) (PriceData.ledger1381.ticket i).terms
      (PriceData.ledger1381.ticket i).price (PriceData.ledger1381.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1381_0000 k

private theorem core1383 : (catalogue 1383).count=10 ∧ (catalogue 1383).axis=0 ∧
    Numbers.base1383=Block.rawMatrix (catalogue 1383).count (catalogue 1383) := by decide +kernel

private theorem windows1383_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1383) PriceData.ledger1383 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1383) PriceData.ledger1383 10 0 Numbers.base1383
    (core1383).1 (core1383).2.1 (core1383).2.2 96 0 11 IntegerChecks.batch1383_0000 k

theorem numeric1383 (i : Fin PriceData.ledger1383.ticketCount) :
    Supported (catalogue 1383) (PriceData.ledger1383.ticket i).terms
      (PriceData.ledger1383.ticket i).price (PriceData.ledger1383.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1383_0000 k

private theorem core1385 : (catalogue 1385).count=10 ∧ (catalogue 1385).axis=0 ∧
    Numbers.base1385=Block.rawMatrix (catalogue 1385).count (catalogue 1385) := by decide +kernel

private theorem windows1385_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1385) PriceData.ledger1385 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1385) PriceData.ledger1385 10 0 Numbers.base1385
    (core1385).1 (core1385).2.1 (core1385).2.2 96 0 12 IntegerChecks.batch1385_0000 k

theorem numeric1385 (i : Fin PriceData.ledger1385.ticketCount) :
    Supported (catalogue 1385) (PriceData.ledger1385.ticket i).terms
      (PriceData.ledger1385.ticket i).price (PriceData.ledger1385.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1385_0000 k

private theorem core1386 : (catalogue 1386).count=11 ∧ (catalogue 1386).axis=0 ∧
    Numbers.base1386=Block.rawMatrix (catalogue 1386).count (catalogue 1386) := by decide +kernel

private theorem windows1386_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1386) PriceData.ledger1386 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1386) PriceData.ledger1386 11 0 Numbers.base1386
    (core1386).1 (core1386).2.1 (core1386).2.2 96 0 12 IntegerChecks.batch1386_0000 k

theorem numeric1386 (i : Fin PriceData.ledger1386.ticketCount) :
    Supported (catalogue 1386) (PriceData.ledger1386.ticket i).terms
      (PriceData.ledger1386.ticket i).price (PriceData.ledger1386.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1386_0000 k

private theorem core1387 : (catalogue 1387).count=11 ∧ (catalogue 1387).axis=0 ∧
    Numbers.base1387=Block.rawMatrix (catalogue 1387).count (catalogue 1387) := by decide +kernel

private theorem windows1387_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 1387) PriceData.ledger1387 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1387) PriceData.ledger1387 11 0 Numbers.base1387
    (core1387).1 (core1387).2.1 (core1387).2.2 96 0 16 IntegerChecks.batch1387_0000 k

theorem numeric1387 (i : Fin PriceData.ledger1387.ticketCount) :
    Supported (catalogue 1387) (PriceData.ledger1387.ticket i).terms
      (PriceData.ledger1387.ticket i).price (PriceData.ledger1387.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1387_0000 k

private theorem core1388 : (catalogue 1388).count=11 ∧ (catalogue 1388).axis=0 ∧
    Numbers.base1388=Block.rawMatrix (catalogue 1388).count (catalogue 1388) := by decide +kernel

private theorem windows1388_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 1388) PriceData.ledger1388 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1388) PriceData.ledger1388 11 0 Numbers.base1388
    (core1388).1 (core1388).2.1 (core1388).2.2 96 0 17 IntegerChecks.batch1388_0000 k

theorem numeric1388 (i : Fin PriceData.ledger1388.ticketCount) :
    Supported (catalogue 1388) (PriceData.ledger1388.ticket i).terms
      (PriceData.ledger1388.ticket i).price (PriceData.ledger1388.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1388_0000 k

private theorem core1389 : (catalogue 1389).count=12 ∧ (catalogue 1389).axis=0 ∧
    Numbers.base1389=Block.rawMatrix (catalogue 1389).count (catalogue 1389) := by decide +kernel

private theorem windows1389_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1389) PriceData.ledger1389 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1389) PriceData.ledger1389 12 0 Numbers.base1389
    (core1389).1 (core1389).2.1 (core1389).2.2 96 0 14 IntegerChecks.batch1389_0000 k

theorem numeric1389 (i : Fin PriceData.ledger1389.ticketCount) :
    Supported (catalogue 1389) (PriceData.ledger1389.ticket i).terms
      (PriceData.ledger1389.ticket i).price (PriceData.ledger1389.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1389_0000 k

private theorem core1390 : (catalogue 1390).count=10 ∧ (catalogue 1390).axis=0 ∧
    Numbers.base1390=Block.rawMatrix (catalogue 1390).count (catalogue 1390) := by decide +kernel

private theorem windows1390_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1390) PriceData.ledger1390 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1390) PriceData.ledger1390 10 0 Numbers.base1390
    (core1390).1 (core1390).2.1 (core1390).2.2 96 0 12 IntegerChecks.batch1390_0000 k

theorem numeric1390 (i : Fin PriceData.ledger1390.ticketCount) :
    Supported (catalogue 1390) (PriceData.ledger1390.ticket i).terms
      (PriceData.ledger1390.ticket i).price (PriceData.ledger1390.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1390_0000 k

private theorem core1391 : (catalogue 1391).count=11 ∧ (catalogue 1391).axis=0 ∧
    Numbers.base1391=Block.rawMatrix (catalogue 1391).count (catalogue 1391) := by decide +kernel

private theorem windows1391_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1391) PriceData.ledger1391 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1391) PriceData.ledger1391 11 0 Numbers.base1391
    (core1391).1 (core1391).2.1 (core1391).2.2 96 0 12 IntegerChecks.batch1391_0000 k

theorem numeric1391 (i : Fin PriceData.ledger1391.ticketCount) :
    Supported (catalogue 1391) (PriceData.ledger1391.ticket i).terms
      (PriceData.ledger1391.ticket i).price (PriceData.ledger1391.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1391_0000 k

private theorem core1392 : (catalogue 1392).count=10 ∧ (catalogue 1392).axis=0 ∧
    Numbers.base1392=Block.rawMatrix (catalogue 1392).count (catalogue 1392) := by decide +kernel

private theorem windows1392_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1392) PriceData.ledger1392 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1392) PriceData.ledger1392 10 0 Numbers.base1392
    (core1392).1 (core1392).2.1 (core1392).2.2 96 0 10 IntegerChecks.batch1392_0000 k

theorem numeric1392 (i : Fin PriceData.ledger1392.ticketCount) :
    Supported (catalogue 1392) (PriceData.ledger1392.ticket i).terms
      (PriceData.ledger1392.ticket i).price (PriceData.ledger1392.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1392_0000 k

private theorem core1394 : (catalogue 1394).count=10 ∧ (catalogue 1394).axis=0 ∧
    Numbers.base1394=Block.rawMatrix (catalogue 1394).count (catalogue 1394) := by decide +kernel

private theorem windows1394_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1394) PriceData.ledger1394 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1394) PriceData.ledger1394 10 0 Numbers.base1394
    (core1394).1 (core1394).2.1 (core1394).2.2 96 0 10 IntegerChecks.batch1394_0000 k

theorem numeric1394 (i : Fin PriceData.ledger1394.ticketCount) :
    Supported (catalogue 1394) (PriceData.ledger1394.ticket i).terms
      (PriceData.ledger1394.ticket i).price (PriceData.ledger1394.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1394_0000 k

private theorem core1395 : (catalogue 1395).count=11 ∧ (catalogue 1395).axis=0 ∧
    Numbers.base1395=Block.rawMatrix (catalogue 1395).count (catalogue 1395) := by decide +kernel

private theorem windows1395_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1395) PriceData.ledger1395 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1395) PriceData.ledger1395 11 0 Numbers.base1395
    (core1395).1 (core1395).2.1 (core1395).2.2 96 0 12 IntegerChecks.batch1395_0000 k

theorem numeric1395 (i : Fin PriceData.ledger1395.ticketCount) :
    Supported (catalogue 1395) (PriceData.ledger1395.ticket i).terms
      (PriceData.ledger1395.ticket i).price (PriceData.ledger1395.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1395_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1397 : (catalogue 1397).count=11 ∧ (catalogue 1397).axis=0 ∧
    Numbers.base1397=Block.rawMatrix (catalogue 1397).count (catalogue 1397) := by decide +kernel

private theorem windows1397_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1397) PriceData.ledger1397 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1397) PriceData.ledger1397 11 0 Numbers.base1397
    (core1397).1 (core1397).2.1 (core1397).2.2 96 0 12 IntegerChecks.batch1397_0000 k

theorem numeric1397 (i : Fin PriceData.ledger1397.ticketCount) :
    Supported (catalogue 1397) (PriceData.ledger1397.ticket i).terms
      (PriceData.ledger1397.ticket i).price (PriceData.ledger1397.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1397_0000 k

private theorem core1402 : (catalogue 1402).count=11 ∧ (catalogue 1402).axis=0 ∧
    Numbers.base1402=Block.rawMatrix (catalogue 1402).count (catalogue 1402) := by decide +kernel

private theorem windows1402_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1402) PriceData.ledger1402 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1402) PriceData.ledger1402 11 0 Numbers.base1402
    (core1402).1 (core1402).2.1 (core1402).2.2 96 0 12 IntegerChecks.batch1402_0000 k

theorem numeric1402 (i : Fin PriceData.ledger1402.ticketCount) :
    Supported (catalogue 1402) (PriceData.ledger1402.ticket i).terms
      (PriceData.ledger1402.ticket i).price (PriceData.ledger1402.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1402_0000 k

private theorem core1404 : (catalogue 1404).count=10 ∧ (catalogue 1404).axis=0 ∧
    Numbers.base1404=Block.rawMatrix (catalogue 1404).count (catalogue 1404) := by decide +kernel

private theorem windows1404_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1404) PriceData.ledger1404 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1404) PriceData.ledger1404 10 0 Numbers.base1404
    (core1404).1 (core1404).2.1 (core1404).2.2 96 0 11 IntegerChecks.batch1404_0000 k

theorem numeric1404 (i : Fin PriceData.ledger1404.ticketCount) :
    Supported (catalogue 1404) (PriceData.ledger1404.ticket i).terms
      (PriceData.ledger1404.ticket i).price (PriceData.ledger1404.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1404_0000 k

private theorem core1408 : (catalogue 1408).count=10 ∧ (catalogue 1408).axis=0 ∧
    Numbers.base1408=Block.rawMatrix (catalogue 1408).count (catalogue 1408) := by decide +kernel

private theorem windows1408_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1408) PriceData.ledger1408 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1408) PriceData.ledger1408 10 0 Numbers.base1408
    (core1408).1 (core1408).2.1 (core1408).2.2 96 0 10 IntegerChecks.batch1408_0000 k

theorem numeric1408 (i : Fin PriceData.ledger1408.ticketCount) :
    Supported (catalogue 1408) (PriceData.ledger1408.ticket i).terms
      (PriceData.ledger1408.ticket i).price (PriceData.ledger1408.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1408_0000 k

private theorem core1410 : (catalogue 1410).count=10 ∧ (catalogue 1410).axis=0 ∧
    Numbers.base1410=Block.rawMatrix (catalogue 1410).count (catalogue 1410) := by decide +kernel

private theorem windows1410_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1410) PriceData.ledger1410 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1410) PriceData.ledger1410 10 0 Numbers.base1410
    (core1410).1 (core1410).2.1 (core1410).2.2 96 0 10 IntegerChecks.batch1410_0000 k

theorem numeric1410 (i : Fin PriceData.ledger1410.ticketCount) :
    Supported (catalogue 1410) (PriceData.ledger1410.ticket i).terms
      (PriceData.ledger1410.ticket i).price (PriceData.ledger1410.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1410_0000 k

private theorem core1411 : (catalogue 1411).count=11 ∧ (catalogue 1411).axis=0 ∧
    Numbers.base1411=Block.rawMatrix (catalogue 1411).count (catalogue 1411) := by decide +kernel

private theorem windows1411_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1411) PriceData.ledger1411 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1411) PriceData.ledger1411 11 0 Numbers.base1411
    (core1411).1 (core1411).2.1 (core1411).2.2 96 0 12 IntegerChecks.batch1411_0000 k

theorem numeric1411 (i : Fin PriceData.ledger1411.ticketCount) :
    Supported (catalogue 1411) (PriceData.ledger1411.ticket i).terms
      (PriceData.ledger1411.ticket i).price (PriceData.ledger1411.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1411_0000 k

private theorem core1413 : (catalogue 1413).count=11 ∧ (catalogue 1413).axis=0 ∧
    Numbers.base1413=Block.rawMatrix (catalogue 1413).count (catalogue 1413) := by decide +kernel

private theorem windows1413_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1413) PriceData.ledger1413 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1413) PriceData.ledger1413 11 0 Numbers.base1413
    (core1413).1 (core1413).2.1 (core1413).2.2 96 0 12 IntegerChecks.batch1413_0000 k

theorem numeric1413 (i : Fin PriceData.ledger1413.ticketCount) :
    Supported (catalogue 1413) (PriceData.ledger1413.ticket i).terms
      (PriceData.ledger1413.ticket i).price (PriceData.ledger1413.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1413_0000 k

private theorem core1418 : (catalogue 1418).count=11 ∧ (catalogue 1418).axis=0 ∧
    Numbers.base1418=Block.rawMatrix (catalogue 1418).count (catalogue 1418) := by decide +kernel

private theorem windows1418_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 1418) PriceData.ledger1418 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1418) PriceData.ledger1418 11 0 Numbers.base1418
    (core1418).1 (core1418).2.1 (core1418).2.2 96 0 17 IntegerChecks.batch1418_0000 k

theorem numeric1418 (i : Fin PriceData.ledger1418.ticketCount) :
    Supported (catalogue 1418) (PriceData.ledger1418.ticket i).terms
      (PriceData.ledger1418.ticket i).price (PriceData.ledger1418.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1418_0000 k

private theorem core1419 : (catalogue 1419).count=11 ∧ (catalogue 1419).axis=0 ∧
    Numbers.base1419=Block.rawMatrix (catalogue 1419).count (catalogue 1419) := by decide +kernel

private theorem windows1419_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 1419) PriceData.ledger1419 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1419) PriceData.ledger1419 11 0 Numbers.base1419
    (core1419).1 (core1419).2.1 (core1419).2.2 96 0 17 IntegerChecks.batch1419_0000 k

theorem numeric1419 (i : Fin PriceData.ledger1419.ticketCount) :
    Supported (catalogue 1419) (PriceData.ledger1419.ticket i).terms
      (PriceData.ledger1419.ticket i).price (PriceData.ledger1419.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1419_0000 k

private theorem core1420 : (catalogue 1420).count=12 ∧ (catalogue 1420).axis=0 ∧
    Numbers.base1420=Block.rawMatrix (catalogue 1420).count (catalogue 1420) := by decide +kernel

private theorem windows1420_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1420) PriceData.ledger1420 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1420) PriceData.ledger1420 12 0 Numbers.base1420
    (core1420).1 (core1420).2.1 (core1420).2.2 96 0 14 IntegerChecks.batch1420_0000 k

theorem numeric1420 (i : Fin PriceData.ledger1420.ticketCount) :
    Supported (catalogue 1420) (PriceData.ledger1420.ticket i).terms
      (PriceData.ledger1420.ticket i).price (PriceData.ledger1420.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1420_0000 k

private theorem core1425 : (catalogue 1425).count=11 ∧ (catalogue 1425).axis=0 ∧
    Numbers.base1425=Block.rawMatrix (catalogue 1425).count (catalogue 1425) := by decide +kernel

private theorem windows1425_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1425) PriceData.ledger1425 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1425) PriceData.ledger1425 11 0 Numbers.base1425
    (core1425).1 (core1425).2.1 (core1425).2.2 96 0 12 IntegerChecks.batch1425_0000 k

theorem numeric1425 (i : Fin PriceData.ledger1425.ticketCount) :
    Supported (catalogue 1425) (PriceData.ledger1425.ticket i).terms
      (PriceData.ledger1425.ticket i).price (PriceData.ledger1425.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1425_0000 k

private theorem core1427 : (catalogue 1427).count=11 ∧ (catalogue 1427).axis=0 ∧
    Numbers.base1427=Block.rawMatrix (catalogue 1427).count (catalogue 1427) := by decide +kernel

private theorem windows1427_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1427) PriceData.ledger1427 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1427) PriceData.ledger1427 11 0 Numbers.base1427
    (core1427).1 (core1427).2.1 (core1427).2.2 96 0 12 IntegerChecks.batch1427_0000 k

theorem numeric1427 (i : Fin PriceData.ledger1427.ticketCount) :
    Supported (catalogue 1427) (PriceData.ledger1427.ticket i).terms
      (PriceData.ledger1427.ticket i).price (PriceData.ledger1427.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1427_0000 k

private theorem core1428 : (catalogue 1428).count=11 ∧ (catalogue 1428).axis=0 ∧
    Numbers.base1428=Block.rawMatrix (catalogue 1428).count (catalogue 1428) := by decide +kernel

private theorem windows1428_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1428) PriceData.ledger1428 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1428) PriceData.ledger1428 11 0 Numbers.base1428
    (core1428).1 (core1428).2.1 (core1428).2.2 96 0 12 IntegerChecks.batch1428_0000 k

theorem numeric1428 (i : Fin PriceData.ledger1428.ticketCount) :
    Supported (catalogue 1428) (PriceData.ledger1428.ticket i).terms
      (PriceData.ledger1428.ticket i).price (PriceData.ledger1428.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1428_0000 k

private theorem core1430 : (catalogue 1430).count=11 ∧ (catalogue 1430).axis=0 ∧
    Numbers.base1430=Block.rawMatrix (catalogue 1430).count (catalogue 1430) := by decide +kernel

private theorem windows1430_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1430) PriceData.ledger1430 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1430) PriceData.ledger1430 11 0 Numbers.base1430
    (core1430).1 (core1430).2.1 (core1430).2.2 96 0 12 IntegerChecks.batch1430_0000 k

theorem numeric1430 (i : Fin PriceData.ledger1430.ticketCount) :
    Supported (catalogue 1430) (PriceData.ledger1430.ticket i).terms
      (PriceData.ledger1430.ticket i).price (PriceData.ledger1430.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1430_0000 k

private theorem core1431 : (catalogue 1431).count=11 ∧ (catalogue 1431).axis=0 ∧
    Numbers.base1431=Block.rawMatrix (catalogue 1431).count (catalogue 1431) := by decide +kernel

private theorem windows1431_0000 (k : Fin 29) :
    Arithmetic.window (catalogue 1431) PriceData.ledger1431 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1431) PriceData.ledger1431 11 0 Numbers.base1431
    (core1431).1 (core1431).2.1 (core1431).2.2 96 0 29 IntegerChecks.batch1431_0000 k

theorem numeric1431 (i : Fin PriceData.ledger1431.ticketCount) :
    Supported (catalogue 1431) (PriceData.ledger1431.ticket i).terms
      (PriceData.ledger1431.ticket i).price (PriceData.ledger1431.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 29 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1431_0000 k

private theorem core1432 : (catalogue 1432).count=12 ∧ (catalogue 1432).axis=0 ∧
    Numbers.base1432=Block.rawMatrix (catalogue 1432).count (catalogue 1432) := by decide +kernel

private theorem windows1432_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1432) PriceData.ledger1432 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1432) PriceData.ledger1432 12 0 Numbers.base1432
    (core1432).1 (core1432).2.1 (core1432).2.2 96 0 14 IntegerChecks.batch1432_0000 k

theorem numeric1432 (i : Fin PriceData.ledger1432.ticketCount) :
    Supported (catalogue 1432) (PriceData.ledger1432.ticket i).terms
      (PriceData.ledger1432.ticket i).price (PriceData.ledger1432.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1432_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

end Levine.BookPair.PriceArithmetic
