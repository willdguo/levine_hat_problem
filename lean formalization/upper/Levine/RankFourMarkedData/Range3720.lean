import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3720 : Holds test 3720 3744 := @tile test 3720 24 (by kernel_check_true)
private theorem p3744 : Holds test 3744 3768 := @tile test 3744 24 (by kernel_check_true)
private theorem p3768 : Holds test 3768 3792 := @tile test 3768 24 (by kernel_check_true)
private theorem p3792 : Holds test 3792 3816 := @tile test 3792 24 (by kernel_check_true)
private theorem p3816 : Holds test 3816 3840 := @tile test 3816 24 (by kernel_check_true)
private theorem p3840 : Holds test 3840 3864 := @tile test 3840 24 (by kernel_check_true)
private theorem p3864 : Holds test 3864 3888 := @tile test 3864 24 (by kernel_check_true)
private theorem p3888 : Holds test 3888 3912 := @tile test 3888 24 (by kernel_check_true)
private theorem p3912 : Holds test 3912 3936 := @tile test 3912 24 (by kernel_check_true)
private theorem p3936 : Holds test 3936 3960 := @tile test 3936 24 (by kernel_check_true)
private theorem p3960 : Holds test 3960 3984 := @tile test 3960 24 (by kernel_check_true)
private theorem p3984 : Holds test 3984 4008 := @tile test 3984 24 (by kernel_check_true)
private theorem p4008 : Holds test 4008 4032 := @tile test 4008 24 (by kernel_check_true)
private theorem p4032 : Holds test 4032 4056 := @tile test 4032 24 (by kernel_check_true)
private theorem p4056 : Holds test 4056 4080 := @tile test 4056 24 (by kernel_check_true)
private theorem p4080 : Holds test 4080 4104 := @tile test 4080 24 (by kernel_check_true)
private theorem p4104 : Holds test 4104 4128 := @tile test 4104 24 (by kernel_check_true)
private theorem p4128 : Holds test 4128 4152 := @tile test 4128 24 (by kernel_check_true)
private theorem p4152 : Holds test 4152 4176 := @tile test 4152 24 (by kernel_check_true)
private theorem p4176 : Holds test 4176 4200 := @tile test 4176 24 (by kernel_check_true)
private theorem p4200 : Holds test 4200 4224 := @tile test 4200 24 (by kernel_check_true)
private theorem p4224 : Holds test 4224 4248 := @tile test 4224 24 (by kernel_check_true)
private theorem p4248 : Holds test 4248 4272 := @tile test 4248 24 (by kernel_check_true)
private theorem p4272 : Holds test 4272 4296 := @tile test 4272 24 (by kernel_check_true)
private theorem p4296 : Holds test 4296 4320 := @tile test 4296 24 (by kernel_check_true)
private theorem p4320 : Holds test 4320 4344 := @tile test 4320 24 (by kernel_check_true)
private theorem p4344 : Holds test 4344 4368 := @tile test 4344 24 (by kernel_check_true)
private theorem p4368 : Holds test 4368 4392 := @tile test 4368 24 (by kernel_check_true)
private theorem p4392 : Holds test 4392 4416 := @tile test 4392 24 (by kernel_check_true)
private theorem p4416 : Holds test 4416 4440 := @tile test 4416 24 (by kernel_check_true)
private theorem p4440 : Holds test 4440 4464 := @tile test 4440 24 (by kernel_check_true)

theorem markedFrom3720 : Holds test 3720 4464 :=
  (join (join (join (join p3720 (join p3744 p3768)) (join (join p3792 p3816) (join p3840 p3864))) (join (join (join p3888 p3912) (join p3936 p3960)) (join (join p3984 p4008) (join p4032 p4056)))) (join (join (join (join p4080 p4104) (join p4128 p4152)) (join (join p4176 p4200) (join p4224 p4248))) (join (join (join p4272 p4296) (join p4320 p4344)) (join (join p4368 p4392) (join p4416 p4440)))))

end Levine.RankFourMarked
