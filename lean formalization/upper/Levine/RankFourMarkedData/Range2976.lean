import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2976 : Holds test 2976 3000 := @tile test 2976 24 (by kernel_check_true)
private theorem p3000 : Holds test 3000 3024 := @tile test 3000 24 (by kernel_check_true)
private theorem p3024 : Holds test 3024 3048 := @tile test 3024 24 (by kernel_check_true)
private theorem p3048 : Holds test 3048 3072 := @tile test 3048 24 (by kernel_check_true)
private theorem p3072 : Holds test 3072 3096 := @tile test 3072 24 (by kernel_check_true)
private theorem p3096 : Holds test 3096 3120 := @tile test 3096 24 (by kernel_check_true)
private theorem p3120 : Holds test 3120 3144 := @tile test 3120 24 (by kernel_check_true)
private theorem p3144 : Holds test 3144 3168 := @tile test 3144 24 (by kernel_check_true)
private theorem p3168 : Holds test 3168 3192 := @tile test 3168 24 (by kernel_check_true)
private theorem p3192 : Holds test 3192 3216 := @tile test 3192 24 (by kernel_check_true)
private theorem p3216 : Holds test 3216 3240 := @tile test 3216 24 (by kernel_check_true)
private theorem p3240 : Holds test 3240 3264 := @tile test 3240 24 (by kernel_check_true)
private theorem p3264 : Holds test 3264 3288 := @tile test 3264 24 (by kernel_check_true)
private theorem p3288 : Holds test 3288 3312 := @tile test 3288 24 (by kernel_check_true)
private theorem p3312 : Holds test 3312 3336 := @tile test 3312 24 (by kernel_check_true)
private theorem p3336 : Holds test 3336 3360 := @tile test 3336 24 (by kernel_check_true)
private theorem p3360 : Holds test 3360 3384 := @tile test 3360 24 (by kernel_check_true)
private theorem p3384 : Holds test 3384 3408 := @tile test 3384 24 (by kernel_check_true)
private theorem p3408 : Holds test 3408 3432 := @tile test 3408 24 (by kernel_check_true)
private theorem p3432 : Holds test 3432 3456 := @tile test 3432 24 (by kernel_check_true)
private theorem p3456 : Holds test 3456 3480 := @tile test 3456 24 (by kernel_check_true)
private theorem p3480 : Holds test 3480 3504 := @tile test 3480 24 (by kernel_check_true)
private theorem p3504 : Holds test 3504 3528 := @tile test 3504 24 (by kernel_check_true)
private theorem p3528 : Holds test 3528 3552 := @tile test 3528 24 (by kernel_check_true)
private theorem p3552 : Holds test 3552 3576 := @tile test 3552 24 (by kernel_check_true)
private theorem p3576 : Holds test 3576 3600 := @tile test 3576 24 (by kernel_check_true)
private theorem p3600 : Holds test 3600 3624 := @tile test 3600 24 (by kernel_check_true)
private theorem p3624 : Holds test 3624 3648 := @tile test 3624 24 (by kernel_check_true)
private theorem p3648 : Holds test 3648 3672 := @tile test 3648 24 (by kernel_check_true)
private theorem p3672 : Holds test 3672 3696 := @tile test 3672 24 (by kernel_check_true)
private theorem p3696 : Holds test 3696 3720 := @tile test 3696 24 (by kernel_check_true)

theorem markedFrom2976 : Holds test 2976 3720 :=
  (join (join (join (join p2976 (join p3000 p3024)) (join (join p3048 p3072) (join p3096 p3120))) (join (join (join p3144 p3168) (join p3192 p3216)) (join (join p3240 p3264) (join p3288 p3312)))) (join (join (join (join p3336 p3360) (join p3384 p3408)) (join (join p3432 p3456) (join p3480 p3504))) (join (join (join p3528 p3552) (join p3576 p3600)) (join (join p3624 p3648) (join p3672 p3696)))))

end Levine.RankFourMarked
