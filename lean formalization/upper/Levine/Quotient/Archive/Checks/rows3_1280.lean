import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows3_1280 : Holds (rowTest 3) 1280 1288 := @tile (rowTest 3) 1280 8 (by decide)

private theorem tile_rows3_1288 : Holds (rowTest 3) 1288 1296 := @tile (rowTest 3) 1288 8 (by decide)

private theorem tile_rows3_1296 : Holds (rowTest 3) 1296 1304 := @tile (rowTest 3) 1296 8 (by decide)

private theorem tile_rows3_1304 : Holds (rowTest 3) 1304 1312 := @tile (rowTest 3) 1304 8 (by decide)

private theorem tile_rows3_1312 : Holds (rowTest 3) 1312 1320 := @tile (rowTest 3) 1312 8 (by decide)

private theorem tile_rows3_1320 : Holds (rowTest 3) 1320 1328 := @tile (rowTest 3) 1320 8 (by decide)

private theorem tile_rows3_1328 : Holds (rowTest 3) 1328 1336 := @tile (rowTest 3) 1328 8 (by decide)

private theorem tile_rows3_1336 : Holds (rowTest 3) 1336 1344 := @tile (rowTest 3) 1336 8 (by decide)

private theorem tile_rows3_1344 : Holds (rowTest 3) 1344 1352 := @tile (rowTest 3) 1344 8 (by decide)

private theorem tile_rows3_1352 : Holds (rowTest 3) 1352 1360 := @tile (rowTest 3) 1352 8 (by decide)

private theorem tile_rows3_1360 : Holds (rowTest 3) 1360 1368 := @tile (rowTest 3) 1360 8 (by decide)

private theorem tile_rows3_1368 : Holds (rowTest 3) 1368 1376 := @tile (rowTest 3) 1368 8 (by decide)

private theorem tile_rows3_1376 : Holds (rowTest 3) 1376 1384 := @tile (rowTest 3) 1376 8 (by decide)

private theorem tile_rows3_1384 : Holds (rowTest 3) 1384 1392 := @tile (rowTest 3) 1384 8 (by decide)

private theorem tile_rows3_1392 : Holds (rowTest 3) 1392 1400 := @tile (rowTest 3) 1392 8 (by decide)

private theorem tile_rows3_1400 : Holds (rowTest 3) 1400 1408 := @tile (rowTest 3) 1400 8 (by decide)

private theorem tile_rows3_1408 : Holds (rowTest 3) 1408 1416 := @tile (rowTest 3) 1408 8 (by decide)

private theorem tile_rows3_1416 : Holds (rowTest 3) 1416 1424 := @tile (rowTest 3) 1416 8 (by decide)

private theorem tile_rows3_1424 : Holds (rowTest 3) 1424 1432 := @tile (rowTest 3) 1424 8 (by decide)

private theorem tile_rows3_1432 : Holds (rowTest 3) 1432 1440 := @tile (rowTest 3) 1432 8 (by decide)

private theorem tile_rows3_1440 : Holds (rowTest 3) 1440 1448 := @tile (rowTest 3) 1440 8 (by decide)

private theorem tile_rows3_1448 : Holds (rowTest 3) 1448 1456 := @tile (rowTest 3) 1448 8 (by decide)

private theorem tile_rows3_1456 : Holds (rowTest 3) 1456 1464 := @tile (rowTest 3) 1456 8 (by decide)

private theorem tile_rows3_1464 : Holds (rowTest 3) 1464 1472 := @tile (rowTest 3) 1464 8 (by decide)

private theorem tile_rows3_1472 : Holds (rowTest 3) 1472 1480 := @tile (rowTest 3) 1472 8 (by decide)

private theorem tile_rows3_1480 : Holds (rowTest 3) 1480 1488 := @tile (rowTest 3) 1480 8 (by decide)

private theorem tile_rows3_1488 : Holds (rowTest 3) 1488 1496 := @tile (rowTest 3) 1488 8 (by decide)

private theorem tile_rows3_1496 : Holds (rowTest 3) 1496 1504 := @tile (rowTest 3) 1496 8 (by decide)

private theorem tile_rows3_1504 : Holds (rowTest 3) 1504 1512 := @tile (rowTest 3) 1504 8 (by decide)

private theorem tile_rows3_1512 : Holds (rowTest 3) 1512 1520 := @tile (rowTest 3) 1512 8 (by decide)

private theorem tile_rows3_1520 : Holds (rowTest 3) 1520 1522 := @tile (rowTest 3) 1520 2 (by decide)

theorem rows3_1280 : Holds (rowTest 3) 1280 1522 :=
  (join (join (join (join tile_rows3_1280 (join tile_rows3_1288 tile_rows3_1296)) (join (join tile_rows3_1304 tile_rows3_1312) (join tile_rows3_1320 tile_rows3_1328))) (join (join (join tile_rows3_1336 tile_rows3_1344) (join tile_rows3_1352 tile_rows3_1360)) (join (join tile_rows3_1368 tile_rows3_1376) (join tile_rows3_1384 tile_rows3_1392)))) (join (join (join (join tile_rows3_1400 tile_rows3_1408) (join tile_rows3_1416 tile_rows3_1424)) (join (join tile_rows3_1432 tile_rows3_1440) (join tile_rows3_1448 tile_rows3_1456))) (join (join (join tile_rows3_1464 tile_rows3_1472) (join tile_rows3_1480 tile_rows3_1488)) (join (join tile_rows3_1496 tile_rows3_1504) (join tile_rows3_1512 tile_rows3_1520)))))

end Levine.SpaceCensus.Archive
