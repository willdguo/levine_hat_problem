import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_1280 : Holds (test 4) 1280 1292 := @tile (test 4) 1280 12 (by kernel_check_true)
private theorem p4_1292 : Holds (test 4) 1292 1304 := @tile (test 4) 1292 12 (by kernel_check_true)
private theorem p4_1304 : Holds (test 4) 1304 1316 := @tile (test 4) 1304 12 (by kernel_check_true)
private theorem p4_1316 : Holds (test 4) 1316 1328 := @tile (test 4) 1316 12 (by kernel_check_true)
private theorem p4_1328 : Holds (test 4) 1328 1340 := @tile (test 4) 1328 12 (by kernel_check_true)
private theorem p4_1340 : Holds (test 4) 1340 1352 := @tile (test 4) 1340 12 (by kernel_check_true)
private theorem p4_1352 : Holds (test 4) 1352 1364 := @tile (test 4) 1352 12 (by kernel_check_true)
private theorem p4_1364 : Holds (test 4) 1364 1376 := @tile (test 4) 1364 12 (by kernel_check_true)
private theorem p4_1376 : Holds (test 4) 1376 1388 := @tile (test 4) 1376 12 (by kernel_check_true)
private theorem p4_1388 : Holds (test 4) 1388 1400 := @tile (test 4) 1388 12 (by kernel_check_true)
private theorem p4_1400 : Holds (test 4) 1400 1412 := @tile (test 4) 1400 12 (by kernel_check_true)
private theorem p4_1412 : Holds (test 4) 1412 1424 := @tile (test 4) 1412 12 (by kernel_check_true)
private theorem p4_1424 : Holds (test 4) 1424 1436 := @tile (test 4) 1424 12 (by kernel_check_true)
private theorem p4_1436 : Holds (test 4) 1436 1448 := @tile (test 4) 1436 12 (by kernel_check_true)
private theorem p4_1448 : Holds (test 4) 1448 1460 := @tile (test 4) 1448 12 (by kernel_check_true)
private theorem p4_1460 : Holds (test 4) 1460 1472 := @tile (test 4) 1460 12 (by kernel_check_true)
private theorem p4_1472 : Holds (test 4) 1472 1484 := @tile (test 4) 1472 12 (by kernel_check_true)
private theorem p4_1484 : Holds (test 4) 1484 1496 := @tile (test 4) 1484 12 (by kernel_check_true)
private theorem p4_1496 : Holds (test 4) 1496 1508 := @tile (test 4) 1496 12 (by kernel_check_true)
private theorem p4_1508 : Holds (test 4) 1508 1520 := @tile (test 4) 1508 12 (by kernel_check_true)
private theorem p4_1520 : Holds (test 4) 1520 1532 := @tile (test 4) 1520 12 (by kernel_check_true)
private theorem p4_1532 : Holds (test 4) 1532 1536 := @tile (test 4) 1532 4 (by kernel_check_true)

theorem segment4_1280 : Holds (test 4) 1280 1536 := (join (join (join (join p4_1280 p4_1292) (join p4_1304 (join p4_1316 p4_1328))) (join (join p4_1340 (join p4_1352 p4_1364)) (join p4_1376 (join p4_1388 p4_1400)))) (join (join (join p4_1412 p4_1424) (join p4_1436 (join p4_1448 p4_1460))) (join (join p4_1472 (join p4_1484 p4_1496)) (join p4_1508 (join p4_1520 p4_1532)))))

end Levine.SmallCutTests
