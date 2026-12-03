import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p744 : Holds test 744 768 := @tile test 744 24 (by kernel_check_true)
private theorem p768 : Holds test 768 792 := @tile test 768 24 (by kernel_check_true)
private theorem p792 : Holds test 792 816 := @tile test 792 24 (by kernel_check_true)
private theorem p816 : Holds test 816 840 := @tile test 816 24 (by kernel_check_true)
private theorem p840 : Holds test 840 864 := @tile test 840 24 (by kernel_check_true)
private theorem p864 : Holds test 864 888 := @tile test 864 24 (by kernel_check_true)
private theorem p888 : Holds test 888 912 := @tile test 888 24 (by kernel_check_true)
private theorem p912 : Holds test 912 936 := @tile test 912 24 (by kernel_check_true)
private theorem p936 : Holds test 936 960 := @tile test 936 24 (by kernel_check_true)
private theorem p960 : Holds test 960 984 := @tile test 960 24 (by kernel_check_true)
private theorem p984 : Holds test 984 1008 := @tile test 984 24 (by kernel_check_true)
private theorem p1008 : Holds test 1008 1032 := @tile test 1008 24 (by kernel_check_true)
private theorem p1032 : Holds test 1032 1056 := @tile test 1032 24 (by kernel_check_true)
private theorem p1056 : Holds test 1056 1080 := @tile test 1056 24 (by kernel_check_true)
private theorem p1080 : Holds test 1080 1104 := @tile test 1080 24 (by kernel_check_true)
private theorem p1104 : Holds test 1104 1128 := @tile test 1104 24 (by kernel_check_true)
private theorem p1128 : Holds test 1128 1152 := @tile test 1128 24 (by kernel_check_true)
private theorem p1152 : Holds test 1152 1176 := @tile test 1152 24 (by kernel_check_true)
private theorem p1176 : Holds test 1176 1200 := @tile test 1176 24 (by kernel_check_true)
private theorem p1200 : Holds test 1200 1224 := @tile test 1200 24 (by kernel_check_true)
private theorem p1224 : Holds test 1224 1248 := @tile test 1224 24 (by kernel_check_true)
private theorem p1248 : Holds test 1248 1272 := @tile test 1248 24 (by kernel_check_true)
private theorem p1272 : Holds test 1272 1296 := @tile test 1272 24 (by kernel_check_true)
private theorem p1296 : Holds test 1296 1320 := @tile test 1296 24 (by kernel_check_true)
private theorem p1320 : Holds test 1320 1344 := @tile test 1320 24 (by kernel_check_true)
private theorem p1344 : Holds test 1344 1368 := @tile test 1344 24 (by kernel_check_true)
private theorem p1368 : Holds test 1368 1392 := @tile test 1368 24 (by kernel_check_true)
private theorem p1392 : Holds test 1392 1416 := @tile test 1392 24 (by kernel_check_true)
private theorem p1416 : Holds test 1416 1440 := @tile test 1416 24 (by kernel_check_true)
private theorem p1440 : Holds test 1440 1464 := @tile test 1440 24 (by kernel_check_true)
private theorem p1464 : Holds test 1464 1488 := @tile test 1464 24 (by kernel_check_true)

theorem markedFrom744 : Holds test 744 1488 :=
  (join (join (join (join p744 (join p768 p792)) (join (join p816 p840) (join p864 p888))) (join (join (join p912 p936) (join p960 p984)) (join (join p1008 p1032) (join p1056 p1080)))) (join (join (join (join p1104 p1128) (join p1152 p1176)) (join (join p1200 p1224) (join p1248 p1272))) (join (join (join p1296 p1320) (join p1344 p1368)) (join (join p1392 p1416) (join p1440 p1464)))))

end Levine.RankFourMarked
