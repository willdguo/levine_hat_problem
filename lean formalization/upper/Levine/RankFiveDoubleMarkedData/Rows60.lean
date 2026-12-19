import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1303 : Holds cached 1303 1319 := @tile cached 1303 16 (by kernel_check_true)
private theorem p1319 : Holds cached 1319 1340 := @tile cached 1319 21 (by kernel_check_true)
private theorem p1340 : Holds cached 1340 1353 := @tile cached 1340 13 (by kernel_check_true)
private theorem p1353 : Holds cached 1353 1355 := @tile cached 1353 2 (by kernel_check_true)
private theorem p1355 : Holds cached 1355 1362 := @tile cached 1355 7 (by kernel_check_true)
private theorem p1362 : Holds cached 1362 1363 := @tile cached 1362 1 (by kernel_check_true)
private theorem p1363 : Holds cached 1363 1365 := @tile cached 1363 2 (by kernel_check_true)
private theorem p1365 : Holds cached 1365 1366 := @tile cached 1365 1 (by kernel_check_true)
private theorem p1366 : Holds cached 1366 1374 := @tile cached 1366 8 (by kernel_check_true)
private theorem p1374 : Holds cached 1374 1385 := @tile cached 1374 11 (by kernel_check_true)
private theorem p1385 : Holds cached 1385 1459 := @tile cached 1385 74 (by kernel_check_true)
private theorem p1459 : Holds cached 1459 1501 := @tile cached 1459 42 (by kernel_check_true)
private theorem p1501 : Holds cached 1501 1502 := @tile cached 1501 1 (by kernel_check_true)
private theorem p1502 : Holds cached 1502 1503 := @tile cached 1502 1 (by kernel_check_true)
private theorem p1503 : Holds cached 1503 1508 := @tile cached 1503 5 (by kernel_check_true)

theorem rows60 : Holds accept 1303 1508 := by
  rw [← cached_eq]
  exact (join (join (join p1303 (join p1319 p1340)) (join (join p1353 p1355) (join p1362 p1363))) (join (join (join p1365 p1366) (join p1374 p1385)) (join (join p1459 p1501) (join p1502 p1503))))

end Levine.RankFiveDoubleMarked
