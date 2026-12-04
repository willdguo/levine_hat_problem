import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile2048 : Holds moveTest 2048 2080 :=
  @tile moveTest 2048 32 (by kernel_check_true)

private theorem tile2080 : Holds moveTest 2080 2112 :=
  @tile moveTest 2080 32 (by kernel_check_true)

private theorem tile2112 : Holds moveTest 2112 2144 :=
  @tile moveTest 2112 32 (by kernel_check_true)

private theorem tile2144 : Holds moveTest 2144 2176 :=
  @tile moveTest 2144 32 (by kernel_check_true)

private theorem tile2176 : Holds moveTest 2176 2208 :=
  @tile moveTest 2176 32 (by kernel_check_true)

private theorem tile2208 : Holds moveTest 2208 2240 :=
  @tile moveTest 2208 32 (by kernel_check_true)

private theorem tile2240 : Holds moveTest 2240 2272 :=
  @tile moveTest 2240 32 (by kernel_check_true)

private theorem tile2272 : Holds moveTest 2272 2304 :=
  @tile moveTest 2272 32 (by kernel_check_true)

private theorem tile2304 : Holds moveTest 2304 2336 :=
  @tile moveTest 2304 32 (by kernel_check_true)

private theorem tile2336 : Holds moveTest 2336 2368 :=
  @tile moveTest 2336 32 (by kernel_check_true)

private theorem tile2368 : Holds moveTest 2368 2400 :=
  @tile moveTest 2368 32 (by kernel_check_true)

private theorem tile2400 : Holds moveTest 2400 2432 :=
  @tile moveTest 2400 32 (by kernel_check_true)

private theorem tile2432 : Holds moveTest 2432 2464 :=
  @tile moveTest 2432 32 (by kernel_check_true)

private theorem tile2464 : Holds moveTest 2464 2496 :=
  @tile moveTest 2464 32 (by kernel_check_true)

private theorem tile2496 : Holds moveTest 2496 2528 :=
  @tile moveTest 2496 32 (by kernel_check_true)

private theorem tile2528 : Holds moveTest 2528 2560 :=
  @tile moveTest 2528 32 (by kernel_check_true)

private theorem tile2560 : Holds moveTest 2560 2592 :=
  @tile moveTest 2560 32 (by kernel_check_true)

private theorem tile2592 : Holds moveTest 2592 2624 :=
  @tile moveTest 2592 32 (by kernel_check_true)

private theorem tile2624 : Holds moveTest 2624 2656 :=
  @tile moveTest 2624 32 (by kernel_check_true)

private theorem tile2656 : Holds moveTest 2656 2688 :=
  @tile moveTest 2656 32 (by kernel_check_true)

private theorem tile2688 : Holds moveTest 2688 2720 :=
  @tile moveTest 2688 32 (by kernel_check_true)

private theorem tile2720 : Holds moveTest 2720 2752 :=
  @tile moveTest 2720 32 (by kernel_check_true)

private theorem tile2752 : Holds moveTest 2752 2784 :=
  @tile moveTest 2752 32 (by kernel_check_true)

private theorem tile2784 : Holds moveTest 2784 2816 :=
  @tile moveTest 2784 32 (by kernel_check_true)

private theorem tile2816 : Holds moveTest 2816 2848 :=
  @tile moveTest 2816 32 (by kernel_check_true)

private theorem tile2848 : Holds moveTest 2848 2880 :=
  @tile moveTest 2848 32 (by kernel_check_true)

private theorem tile2880 : Holds moveTest 2880 2912 :=
  @tile moveTest 2880 32 (by kernel_check_true)

private theorem tile2912 : Holds moveTest 2912 2944 :=
  @tile moveTest 2912 32 (by kernel_check_true)

private theorem tile2944 : Holds moveTest 2944 2976 :=
  @tile moveTest 2944 32 (by kernel_check_true)

private theorem tile2976 : Holds moveTest 2976 3008 :=
  @tile moveTest 2976 32 (by kernel_check_true)

private theorem tile3008 : Holds moveTest 3008 3040 :=
  @tile moveTest 3008 32 (by kernel_check_true)

private theorem tile3040 : Holds moveTest 3040 3072 :=
  @tile moveTest 3040 32 (by kernel_check_true)

private theorem tile3072 : Holds moveTest 3072 3104 :=
  @tile moveTest 3072 32 (by kernel_check_true)

private theorem tile3104 : Holds moveTest 3104 3136 :=
  @tile moveTest 3104 32 (by kernel_check_true)

private theorem tile3136 : Holds moveTest 3136 3168 :=
  @tile moveTest 3136 32 (by kernel_check_true)

private theorem tile3168 : Holds moveTest 3168 3200 :=
  @tile moveTest 3168 32 (by kernel_check_true)

private theorem tile3200 : Holds moveTest 3200 3232 :=
  @tile moveTest 3200 32 (by kernel_check_true)

private theorem tile3232 : Holds moveTest 3232 3264 :=
  @tile moveTest 3232 32 (by kernel_check_true)

private theorem tile3264 : Holds moveTest 3264 3296 :=
  @tile moveTest 3264 32 (by kernel_check_true)

private theorem tile3296 : Holds moveTest 3296 3328 :=
  @tile moveTest 3296 32 (by kernel_check_true)

private theorem tile3328 : Holds moveTest 3328 3360 :=
  @tile moveTest 3328 32 (by kernel_check_true)

private theorem tile3360 : Holds moveTest 3360 3392 :=
  @tile moveTest 3360 32 (by kernel_check_true)

private theorem tile3392 : Holds moveTest 3392 3424 :=
  @tile moveTest 3392 32 (by kernel_check_true)

private theorem tile3424 : Holds moveTest 3424 3456 :=
  @tile moveTest 3424 32 (by kernel_check_true)

private theorem tile3456 : Holds moveTest 3456 3488 :=
  @tile moveTest 3456 32 (by kernel_check_true)

private theorem tile3488 : Holds moveTest 3488 3520 :=
  @tile moveTest 3488 32 (by kernel_check_true)

private theorem tile3520 : Holds moveTest 3520 3552 :=
  @tile moveTest 3520 32 (by kernel_check_true)

private theorem tile3552 : Holds moveTest 3552 3584 :=
  @tile moveTest 3552 32 (by kernel_check_true)

private theorem tile3584 : Holds moveTest 3584 3616 :=
  @tile moveTest 3584 32 (by kernel_check_true)

private theorem tile3616 : Holds moveTest 3616 3648 :=
  @tile moveTest 3616 32 (by kernel_check_true)

private theorem tile3648 : Holds moveTest 3648 3680 :=
  @tile moveTest 3648 32 (by kernel_check_true)

private theorem tile3680 : Holds moveTest 3680 3712 :=
  @tile moveTest 3680 32 (by kernel_check_true)

private theorem tile3712 : Holds moveTest 3712 3744 :=
  @tile moveTest 3712 32 (by kernel_check_true)

private theorem tile3744 : Holds moveTest 3744 3776 :=
  @tile moveTest 3744 32 (by kernel_check_true)

private theorem tile3776 : Holds moveTest 3776 3808 :=
  @tile moveTest 3776 32 (by kernel_check_true)

private theorem tile3808 : Holds moveTest 3808 3840 :=
  @tile moveTest 3808 32 (by kernel_check_true)

private theorem tile3840 : Holds moveTest 3840 3872 :=
  @tile moveTest 3840 32 (by kernel_check_true)

private theorem tile3872 : Holds moveTest 3872 3904 :=
  @tile moveTest 3872 32 (by kernel_check_true)

private theorem tile3904 : Holds moveTest 3904 3936 :=
  @tile moveTest 3904 32 (by kernel_check_true)

private theorem tile3936 : Holds moveTest 3936 3968 :=
  @tile moveTest 3936 32 (by kernel_check_true)

private theorem tile3968 : Holds moveTest 3968 4000 :=
  @tile moveTest 3968 32 (by kernel_check_true)

private theorem tile4000 : Holds moveTest 4000 4032 :=
  @tile moveTest 4000 32 (by kernel_check_true)

private theorem tile4032 : Holds moveTest 4032 4064 :=
  @tile moveTest 4032 32 (by kernel_check_true)

private theorem tile4064 : Holds moveTest 4064 4096 :=
  @tile moveTest 4064 32 (by kernel_check_true)

theorem rows2048 : Holds moveTest 2048 4096 :=
  (join (join (join (join (join (join tile2048 tile2080) (join tile2112 tile2144)) (join (join tile2176 tile2208) (join tile2240 tile2272))) (join (join (join tile2304 tile2336) (join tile2368 tile2400)) (join (join tile2432 tile2464) (join tile2496 tile2528)))) (join (join (join (join tile2560 tile2592) (join tile2624 tile2656)) (join (join tile2688 tile2720) (join tile2752 tile2784))) (join (join (join tile2816 tile2848) (join tile2880 tile2912)) (join (join tile2944 tile2976) (join tile3008 tile3040))))) (join (join (join (join (join tile3072 tile3104) (join tile3136 tile3168)) (join (join tile3200 tile3232) (join tile3264 tile3296))) (join (join (join tile3328 tile3360) (join tile3392 tile3424)) (join (join tile3456 tile3488) (join tile3520 tile3552)))) (join (join (join (join tile3584 tile3616) (join tile3648 tile3680)) (join (join tile3712 tile3744) (join tile3776 tile3808))) (join (join (join tile3840 tile3872) (join tile3904 tile3936)) (join (join tile3968 tile4000) (join tile4032 tile4064))))))

end Levine.RankThreeLowData
