import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile1280 : Holds test 1280 1284 :=
  @tile test 1280 4 (by kernel_check_true)

private theorem tile1284 : Holds test 1284 1288 :=
  @tile test 1284 4 (by kernel_check_true)

private theorem tile1288 : Holds test 1288 1292 :=
  @tile test 1288 4 (by kernel_check_true)

private theorem tile1292 : Holds test 1292 1296 :=
  @tile test 1292 4 (by kernel_check_true)

private theorem tile1296 : Holds test 1296 1300 :=
  @tile test 1296 4 (by kernel_check_true)

private theorem tile1300 : Holds test 1300 1304 :=
  @tile test 1300 4 (by kernel_check_true)

private theorem tile1304 : Holds test 1304 1308 :=
  @tile test 1304 4 (by kernel_check_true)

private theorem tile1308 : Holds test 1308 1312 :=
  @tile test 1308 4 (by kernel_check_true)

private theorem tile1312 : Holds test 1312 1316 :=
  @tile test 1312 4 (by kernel_check_true)

private theorem tile1316 : Holds test 1316 1320 :=
  @tile test 1316 4 (by kernel_check_true)

private theorem tile1320 : Holds test 1320 1324 :=
  @tile test 1320 4 (by kernel_check_true)

private theorem tile1324 : Holds test 1324 1328 :=
  @tile test 1324 4 (by kernel_check_true)

private theorem tile1328 : Holds test 1328 1332 :=
  @tile test 1328 4 (by kernel_check_true)

private theorem tile1332 : Holds test 1332 1336 :=
  @tile test 1332 4 (by kernel_check_true)

private theorem tile1336 : Holds test 1336 1340 :=
  @tile test 1336 4 (by kernel_check_true)

private theorem tile1340 : Holds test 1340 1344 :=
  @tile test 1340 4 (by kernel_check_true)

private theorem tile1344 : Holds test 1344 1345 :=
  @tile test 1344 1 (by kernel_check_true)

private theorem tile1345 : Holds test 1345 1346 :=
  @tile test 1345 1 (by kernel_check_true)

private theorem tile1346 : Holds test 1346 1347 :=
  @tile test 1346 1 (by kernel_check_true)

private theorem tile1347 : Holds test 1347 1348 :=
  @tile test 1347 1 (by kernel_check_true)

private theorem tile1348 : Holds test 1348 1352 :=
  @tile test 1348 4 (by kernel_check_true)

private theorem tile1352 : Holds test 1352 1356 :=
  @tile test 1352 4 (by kernel_check_true)

private theorem tile1356 : Holds test 1356 1360 :=
  @tile test 1356 4 (by kernel_check_true)

private theorem tile1360 : Holds test 1360 1364 :=
  @tile test 1360 4 (by kernel_check_true)

private theorem tile1364 : Holds test 1364 1368 :=
  @tile test 1364 4 (by kernel_check_true)

private theorem tile1368 : Holds test 1368 1372 :=
  @tile test 1368 4 (by kernel_check_true)

private theorem tile1372 : Holds test 1372 1376 :=
  @tile test 1372 4 (by kernel_check_true)

private theorem tile1376 : Holds test 1376 1380 :=
  @tile test 1376 4 (by kernel_check_true)

private theorem tile1380 : Holds test 1380 1384 :=
  @tile test 1380 4 (by kernel_check_true)

private theorem tile1384 : Holds test 1384 1388 :=
  @tile test 1384 4 (by kernel_check_true)

private theorem tile1388 : Holds test 1388 1392 :=
  @tile test 1388 4 (by kernel_check_true)

private theorem tile1392 : Holds test 1392 1396 :=
  @tile test 1392 4 (by kernel_check_true)

private theorem tile1396 : Holds test 1396 1400 :=
  @tile test 1396 4 (by kernel_check_true)

private theorem tile1400 : Holds test 1400 1404 :=
  @tile test 1400 4 (by kernel_check_true)

private theorem tile1404 : Holds test 1404 1408 :=
  @tile test 1404 4 (by kernel_check_true)

private theorem tile1408 : Holds test 1408 1412 :=
  @tile test 1408 4 (by kernel_check_true)

private theorem tile1412 : Holds test 1412 1416 :=
  @tile test 1412 4 (by kernel_check_true)

private theorem tile1416 : Holds test 1416 1420 :=
  @tile test 1416 4 (by kernel_check_true)

private theorem tile1420 : Holds test 1420 1424 :=
  @tile test 1420 4 (by kernel_check_true)

private theorem tile1424 : Holds test 1424 1428 :=
  @tile test 1424 4 (by kernel_check_true)

private theorem tile1428 : Holds test 1428 1432 :=
  @tile test 1428 4 (by kernel_check_true)

private theorem tile1432 : Holds test 1432 1436 :=
  @tile test 1432 4 (by kernel_check_true)

private theorem tile1436 : Holds test 1436 1440 :=
  @tile test 1436 4 (by kernel_check_true)

private theorem tile1440 : Holds test 1440 1444 :=
  @tile test 1440 4 (by kernel_check_true)

private theorem tile1444 : Holds test 1444 1448 :=
  @tile test 1444 4 (by kernel_check_true)

private theorem tile1448 : Holds test 1448 1452 :=
  @tile test 1448 4 (by kernel_check_true)

private theorem tile1452 : Holds test 1452 1456 :=
  @tile test 1452 4 (by kernel_check_true)

private theorem tile1456 : Holds test 1456 1460 :=
  @tile test 1456 4 (by kernel_check_true)

private theorem tile1460 : Holds test 1460 1464 :=
  @tile test 1460 4 (by kernel_check_true)

private theorem tile1464 : Holds test 1464 1468 :=
  @tile test 1464 4 (by kernel_check_true)

private theorem tile1468 : Holds test 1468 1472 :=
  @tile test 1468 4 (by kernel_check_true)

private theorem tile1472 : Holds test 1472 1476 :=
  @tile test 1472 4 (by kernel_check_true)

private theorem tile1476 : Holds test 1476 1480 :=
  @tile test 1476 4 (by kernel_check_true)

private theorem tile1480 : Holds test 1480 1484 :=
  @tile test 1480 4 (by kernel_check_true)

private theorem tile1484 : Holds test 1484 1488 :=
  @tile test 1484 4 (by kernel_check_true)

private theorem tile1488 : Holds test 1488 1492 :=
  @tile test 1488 4 (by kernel_check_true)

private theorem tile1492 : Holds test 1492 1496 :=
  @tile test 1492 4 (by kernel_check_true)

private theorem tile1496 : Holds test 1496 1500 :=
  @tile test 1496 4 (by kernel_check_true)

private theorem tile1500 : Holds test 1500 1504 :=
  @tile test 1500 4 (by kernel_check_true)

private theorem tile1504 : Holds test 1504 1508 :=
  @tile test 1504 4 (by kernel_check_true)

private theorem tile1508 : Holds test 1508 1512 :=
  @tile test 1508 4 (by kernel_check_true)

private theorem tile1512 : Holds test 1512 1516 :=
  @tile test 1512 4 (by kernel_check_true)

private theorem tile1516 : Holds test 1516 1520 :=
  @tile test 1516 4 (by kernel_check_true)

private theorem tile1520 : Holds test 1520 1524 :=
  @tile test 1520 4 (by kernel_check_true)

private theorem tile1524 : Holds test 1524 1528 :=
  @tile test 1524 4 (by kernel_check_true)

private theorem tile1528 : Holds test 1528 1532 :=
  @tile test 1528 4 (by kernel_check_true)

private theorem tile1532 : Holds test 1532 1536 :=
  @tile test 1532 4 (by kernel_check_true)

theorem rows1280 : Holds test 1280 1536 :=
  (join (join (join (join (join (join tile1280 tile1284) (join tile1288 tile1292)) (join (join tile1296 tile1300) (join tile1304 tile1308))) (join (join (join tile1312 tile1316) (join tile1320 tile1324)) (join (join tile1328 tile1332) (join tile1336 tile1340)))) (join (join (join (join tile1344 tile1345) (join tile1346 tile1347)) (join (join tile1348 tile1352) (join tile1356 tile1360))) (join (join (join tile1364 tile1368) (join tile1372 tile1376)) (join (join tile1380 tile1384) (join tile1388 (join tile1392 tile1396)))))) (join (join (join (join (join tile1400 tile1404) (join tile1408 tile1412)) (join (join tile1416 tile1420) (join tile1424 tile1428))) (join (join (join tile1432 tile1436) (join tile1440 tile1444)) (join (join tile1448 tile1452) (join tile1456 (join tile1460 tile1464))))) (join (join (join (join tile1468 tile1472) (join tile1476 tile1480)) (join (join tile1484 tile1488) (join tile1492 tile1496))) (join (join (join tile1500 tile1504) (join tile1508 tile1512)) (join (join tile1516 tile1520) (join tile1524 (join tile1528 tile1532)))))))

end Levine.RankThreeLowModel
