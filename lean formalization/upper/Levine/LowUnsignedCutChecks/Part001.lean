import Levine.LowUnsignedPriceMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem cutAtFrom2048 : Covers cutAt 2048 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2080 : Covers cutAt 2080 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2112 : Covers cutAt 2112 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2144 : Covers cutAt 2144 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2176 : Covers cutAt 2176 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2208 : Covers cutAt 2208 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2240 : Covers cutAt 2240 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2272 : Covers cutAt 2272 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2304 : Covers cutAt 2304 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2336 : Covers cutAt 2336 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2368 : Covers cutAt 2368 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2400 : Covers cutAt 2400 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2432 : Covers cutAt 2432 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2464 : Covers cutAt 2464 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2496 : Covers cutAt 2496 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2528 : Covers cutAt 2528 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2560 : Covers cutAt 2560 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2592 : Covers cutAt 2592 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2624 : Covers cutAt 2624 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2656 : Covers cutAt 2656 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2688 : Covers cutAt 2688 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2720 : Covers cutAt 2720 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2752 : Covers cutAt 2752 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2784 : Covers cutAt 2784 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2816 : Covers cutAt 2816 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2848 : Covers cutAt 2848 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2880 : Covers cutAt 2880 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2912 : Covers cutAt 2912 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2944 : Covers cutAt 2944 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2976 : Covers cutAt 2976 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3008 : Covers cutAt 3008 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3040 : Covers cutAt 3040 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3072 : Covers cutAt 3072 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3104 : Covers cutAt 3104 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3136 : Covers cutAt 3136 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3168 : Covers cutAt 3168 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3200 : Covers cutAt 3200 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3232 : Covers cutAt 3232 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3264 : Covers cutAt 3264 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3296 : Covers cutAt 3296 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3328 : Covers cutAt 3328 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3360 : Covers cutAt 3360 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3392 : Covers cutAt 3392 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3424 : Covers cutAt 3424 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3456 : Covers cutAt 3456 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3488 : Covers cutAt 3488 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3520 : Covers cutAt 3520 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3552 : Covers cutAt 3552 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom3584 : Covers cutAt 3584 32 :=
  covers_checked (by decide +kernel)

theorem cutAtPart001 : Covers cutAt 2048 1568 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join cutAtFrom2048 (covers_join cutAtFrom2080 cutAtFrom2112)) (covers_join cutAtFrom2144 (covers_join cutAtFrom2176 cutAtFrom2208))) (covers_join (covers_join cutAtFrom2240 (covers_join cutAtFrom2272 cutAtFrom2304)) (covers_join cutAtFrom2336 (covers_join cutAtFrom2368 cutAtFrom2400)))) (covers_join (covers_join (covers_join cutAtFrom2432 (covers_join cutAtFrom2464 cutAtFrom2496)) (covers_join cutAtFrom2528 (covers_join cutAtFrom2560 cutAtFrom2592))) (covers_join (covers_join cutAtFrom2624 (covers_join cutAtFrom2656 cutAtFrom2688)) (covers_join cutAtFrom2720 (covers_join cutAtFrom2752 cutAtFrom2784))))) (covers_join (covers_join (covers_join (covers_join cutAtFrom2816 (covers_join cutAtFrom2848 cutAtFrom2880)) (covers_join cutAtFrom2912 (covers_join cutAtFrom2944 cutAtFrom2976))) (covers_join (covers_join cutAtFrom3008 (covers_join cutAtFrom3040 cutAtFrom3072)) (covers_join cutAtFrom3104 (covers_join cutAtFrom3136 cutAtFrom3168)))) (covers_join (covers_join (covers_join cutAtFrom3200 (covers_join cutAtFrom3232 cutAtFrom3264)) (covers_join cutAtFrom3296 (covers_join cutAtFrom3328 cutAtFrom3360))) (covers_join (covers_join cutAtFrom3392 (covers_join cutAtFrom3424 cutAtFrom3456)) (covers_join (covers_join cutAtFrom3488 cutAtFrom3520) (covers_join cutAtFrom3552 cutAtFrom3584))))))

end Levine.LowUnsigned
