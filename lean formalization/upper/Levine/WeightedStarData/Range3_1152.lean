import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w3_1152 : Holds (test 3) 1152 1164 := @tile (test 3) 1152 12 (by kernel_check_true)
private theorem w3_1164 : Holds (test 3) 1164 1176 := @tile (test 3) 1164 12 (by kernel_check_true)
private theorem w3_1176 : Holds (test 3) 1176 1188 := @tile (test 3) 1176 12 (by kernel_check_true)
private theorem w3_1188 : Holds (test 3) 1188 1200 := @tile (test 3) 1188 12 (by kernel_check_true)
private theorem w3_1200 : Holds (test 3) 1200 1212 := @tile (test 3) 1200 12 (by kernel_check_true)
private theorem w3_1212 : Holds (test 3) 1212 1224 := @tile (test 3) 1212 12 (by kernel_check_true)
private theorem w3_1224 : Holds (test 3) 1224 1236 := @tile (test 3) 1224 12 (by kernel_check_true)
private theorem w3_1236 : Holds (test 3) 1236 1248 := @tile (test 3) 1236 12 (by kernel_check_true)
private theorem w3_1248 : Holds (test 3) 1248 1260 := @tile (test 3) 1248 12 (by kernel_check_true)
private theorem w3_1260 : Holds (test 3) 1260 1272 := @tile (test 3) 1260 12 (by kernel_check_true)
private theorem w3_1272 : Holds (test 3) 1272 1284 := @tile (test 3) 1272 12 (by kernel_check_true)
private theorem w3_1284 : Holds (test 3) 1284 1296 := @tile (test 3) 1284 12 (by kernel_check_true)
private theorem w3_1296 : Holds (test 3) 1296 1308 := @tile (test 3) 1296 12 (by kernel_check_true)
private theorem w3_1308 : Holds (test 3) 1308 1320 := @tile (test 3) 1308 12 (by kernel_check_true)
private theorem w3_1320 : Holds (test 3) 1320 1332 := @tile (test 3) 1320 12 (by kernel_check_true)
private theorem w3_1332 : Holds (test 3) 1332 1344 := @tile (test 3) 1332 12 (by kernel_check_true)

theorem segment3_1152 : Holds (test 3) 1152 1344 := (join (join (join (join w3_1152 w3_1164) (join w3_1176 w3_1188)) (join (join w3_1200 w3_1212) (join w3_1224 w3_1236))) (join (join (join w3_1248 w3_1260) (join w3_1272 w3_1284)) (join (join w3_1296 w3_1308) (join w3_1320 w3_1332))))

private theorem w3_1344 : Holds (test 3) 1344 1356 := @tile (test 3) 1344 12 (by kernel_check_true)
private theorem w3_1356 : Holds (test 3) 1356 1368 := @tile (test 3) 1356 12 (by kernel_check_true)
private theorem w3_1368 : Holds (test 3) 1368 1380 := @tile (test 3) 1368 12 (by kernel_check_true)
private theorem w3_1380 : Holds (test 3) 1380 1392 := @tile (test 3) 1380 12 (by kernel_check_true)
private theorem w3_1392 : Holds (test 3) 1392 1404 := @tile (test 3) 1392 12 (by kernel_check_true)
private theorem w3_1404 : Holds (test 3) 1404 1416 := @tile (test 3) 1404 12 (by kernel_check_true)
private theorem w3_1416 : Holds (test 3) 1416 1428 := @tile (test 3) 1416 12 (by kernel_check_true)
private theorem w3_1428 : Holds (test 3) 1428 1440 := @tile (test 3) 1428 12 (by kernel_check_true)
private theorem w3_1440 : Holds (test 3) 1440 1452 := @tile (test 3) 1440 12 (by kernel_check_true)
private theorem w3_1452 : Holds (test 3) 1452 1464 := @tile (test 3) 1452 12 (by kernel_check_true)
private theorem w3_1464 : Holds (test 3) 1464 1476 := @tile (test 3) 1464 12 (by kernel_check_true)
private theorem w3_1476 : Holds (test 3) 1476 1488 := @tile (test 3) 1476 12 (by kernel_check_true)
private theorem w3_1488 : Holds (test 3) 1488 1500 := @tile (test 3) 1488 12 (by kernel_check_true)
private theorem w3_1500 : Holds (test 3) 1500 1512 := @tile (test 3) 1500 12 (by kernel_check_true)
private theorem w3_1512 : Holds (test 3) 1512 1522 := @tile (test 3) 1512 10 (by kernel_check_true)

theorem segment3_1344 : Holds (test 3) 1344 1522 := (join (join (join w3_1344 (join w3_1356 w3_1368)) (join (join w3_1380 w3_1392) (join w3_1404 w3_1416))) (join (join (join w3_1428 w3_1440) (join w3_1452 w3_1464)) (join (join w3_1476 w3_1488) (join w3_1500 w3_1512))))

end Levine.WeightedStarTests
