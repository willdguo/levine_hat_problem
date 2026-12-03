import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2232 : Holds test 2232 2256 := @tile test 2232 24 (by kernel_check_true)
private theorem p2256 : Holds test 2256 2280 := @tile test 2256 24 (by kernel_check_true)
private theorem p2280 : Holds test 2280 2304 := @tile test 2280 24 (by kernel_check_true)
private theorem p2304 : Holds test 2304 2328 := @tile test 2304 24 (by kernel_check_true)
private theorem p2328 : Holds test 2328 2352 := @tile test 2328 24 (by kernel_check_true)
private theorem p2352 : Holds test 2352 2376 := @tile test 2352 24 (by kernel_check_true)
private theorem p2376 : Holds test 2376 2400 := @tile test 2376 24 (by kernel_check_true)
private theorem p2400 : Holds test 2400 2424 := @tile test 2400 24 (by kernel_check_true)
private theorem p2424 : Holds test 2424 2448 := @tile test 2424 24 (by kernel_check_true)
private theorem p2448 : Holds test 2448 2472 := @tile test 2448 24 (by kernel_check_true)
private theorem p2472 : Holds test 2472 2496 := @tile test 2472 24 (by kernel_check_true)
private theorem p2496 : Holds test 2496 2520 := @tile test 2496 24 (by kernel_check_true)
private theorem p2520 : Holds test 2520 2544 := @tile test 2520 24 (by kernel_check_true)
private theorem p2544 : Holds test 2544 2568 := @tile test 2544 24 (by kernel_check_true)
private theorem p2568 : Holds test 2568 2592 := @tile test 2568 24 (by kernel_check_true)
private theorem p2592 : Holds test 2592 2616 := @tile test 2592 24 (by kernel_check_true)
private theorem p2616 : Holds test 2616 2640 := @tile test 2616 24 (by kernel_check_true)
private theorem p2640 : Holds test 2640 2664 := @tile test 2640 24 (by kernel_check_true)
private theorem p2664 : Holds test 2664 2688 := @tile test 2664 24 (by kernel_check_true)
private theorem p2688 : Holds test 2688 2712 := @tile test 2688 24 (by kernel_check_true)
private theorem p2712 : Holds test 2712 2736 := @tile test 2712 24 (by kernel_check_true)
private theorem p2736 : Holds test 2736 2760 := @tile test 2736 24 (by kernel_check_true)
private theorem p2760 : Holds test 2760 2784 := @tile test 2760 24 (by kernel_check_true)
private theorem p2784 : Holds test 2784 2808 := @tile test 2784 24 (by kernel_check_true)
private theorem p2808 : Holds test 2808 2832 := @tile test 2808 24 (by kernel_check_true)
private theorem p2832 : Holds test 2832 2856 := @tile test 2832 24 (by kernel_check_true)
private theorem p2856 : Holds test 2856 2880 := @tile test 2856 24 (by kernel_check_true)
private theorem p2880 : Holds test 2880 2904 := @tile test 2880 24 (by kernel_check_true)
private theorem p2904 : Holds test 2904 2928 := @tile test 2904 24 (by kernel_check_true)
private theorem p2928 : Holds test 2928 2952 := @tile test 2928 24 (by kernel_check_true)
private theorem p2952 : Holds test 2952 2976 := @tile test 2952 24 (by kernel_check_true)

theorem markedFrom2232 : Holds test 2232 2976 :=
  (join (join (join (join p2232 (join p2256 p2280)) (join (join p2304 p2328) (join p2352 p2376))) (join (join (join p2400 p2424) (join p2448 p2472)) (join (join p2496 p2520) (join p2544 p2568)))) (join (join (join (join p2592 p2616) (join p2640 p2664)) (join (join p2688 p2712) (join p2736 p2760))) (join (join (join p2784 p2808) (join p2832 p2856)) (join (join p2880 p2904) (join p2928 p2952)))))

end Levine.RankFourMarked
