import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1488 : Holds test 1488 1512 := @tile test 1488 24 (by kernel_check_true)
private theorem p1512 : Holds test 1512 1536 := @tile test 1512 24 (by kernel_check_true)
private theorem p1536 : Holds test 1536 1560 := @tile test 1536 24 (by kernel_check_true)
private theorem p1560 : Holds test 1560 1584 := @tile test 1560 24 (by kernel_check_true)
private theorem p1584 : Holds test 1584 1608 := @tile test 1584 24 (by kernel_check_true)
private theorem p1608 : Holds test 1608 1632 := @tile test 1608 24 (by kernel_check_true)
private theorem p1632 : Holds test 1632 1656 := @tile test 1632 24 (by kernel_check_true)
private theorem p1656 : Holds test 1656 1680 := @tile test 1656 24 (by kernel_check_true)
private theorem p1680 : Holds test 1680 1704 := @tile test 1680 24 (by kernel_check_true)
private theorem p1704 : Holds test 1704 1728 := @tile test 1704 24 (by kernel_check_true)
private theorem p1728 : Holds test 1728 1752 := @tile test 1728 24 (by kernel_check_true)
private theorem p1752 : Holds test 1752 1776 := @tile test 1752 24 (by kernel_check_true)
private theorem p1776 : Holds test 1776 1800 := @tile test 1776 24 (by kernel_check_true)
private theorem p1800 : Holds test 1800 1824 := @tile test 1800 24 (by kernel_check_true)
private theorem p1824 : Holds test 1824 1848 := @tile test 1824 24 (by kernel_check_true)
private theorem p1848 : Holds test 1848 1872 := @tile test 1848 24 (by kernel_check_true)
private theorem p1872 : Holds test 1872 1896 := @tile test 1872 24 (by kernel_check_true)
private theorem p1896 : Holds test 1896 1920 := @tile test 1896 24 (by kernel_check_true)
private theorem p1920 : Holds test 1920 1944 := @tile test 1920 24 (by kernel_check_true)
private theorem p1944 : Holds test 1944 1968 := @tile test 1944 24 (by kernel_check_true)
private theorem p1968 : Holds test 1968 1992 := @tile test 1968 24 (by kernel_check_true)
private theorem p1992 : Holds test 1992 2016 := @tile test 1992 24 (by kernel_check_true)
private theorem p2016 : Holds test 2016 2040 := @tile test 2016 24 (by kernel_check_true)
private theorem p2040 : Holds test 2040 2064 := @tile test 2040 24 (by kernel_check_true)
private theorem p2064 : Holds test 2064 2088 := @tile test 2064 24 (by kernel_check_true)
private theorem p2088 : Holds test 2088 2112 := @tile test 2088 24 (by kernel_check_true)
private theorem p2112 : Holds test 2112 2136 := @tile test 2112 24 (by kernel_check_true)
private theorem p2136 : Holds test 2136 2160 := @tile test 2136 24 (by kernel_check_true)
private theorem p2160 : Holds test 2160 2184 := @tile test 2160 24 (by kernel_check_true)
private theorem p2184 : Holds test 2184 2208 := @tile test 2184 24 (by kernel_check_true)
private theorem p2208 : Holds test 2208 2232 := @tile test 2208 24 (by kernel_check_true)

theorem markedFrom1488 : Holds test 1488 2232 :=
  (join (join (join (join p1488 (join p1512 p1536)) (join (join p1560 p1584) (join p1608 p1632))) (join (join (join p1656 p1680) (join p1704 p1728)) (join (join p1752 p1776) (join p1800 p1824)))) (join (join (join (join p1848 p1872) (join p1896 p1920)) (join (join p1944 p1968) (join p1992 p2016))) (join (join (join p2040 p2064) (join p2088 p2112)) (join (join p2136 p2160) (join p2184 p2208)))))

end Levine.RankFourMarked
