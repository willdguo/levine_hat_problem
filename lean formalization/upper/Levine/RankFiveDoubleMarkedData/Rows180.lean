import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3821 : Holds shared 3821 3840 := @tile shared 3821 19 (by kernel_check_true)
private theorem p3840 : Holds shared 3840 3858 := @tile shared 3840 18 (by kernel_check_true)
private theorem p3858 : Holds shared 3858 3864 := @tile shared 3858 6 (by kernel_check_true)
private theorem p3864 : Holds shared 3864 3866 := @tile shared 3864 2 (by kernel_check_true)
private theorem p3866 : Holds shared 3866 3871 := @tile shared 3866 5 (by kernel_check_true)
private theorem p3871 : Holds shared 3871 3883 := @tile shared 3871 12 (by kernel_check_true)
private theorem p3883 : Holds shared 3883 3966 := @tile shared 3883 83 (by kernel_check_true)
private theorem p3966 : Holds shared 3966 3980 := @tile shared 3966 14 (by kernel_check_true)
private theorem p3980 : Holds shared 3980 4003 := @tile shared 3980 23 (by kernel_check_true)
private theorem p4003 : Holds shared 4003 4020 := @tile shared 4003 17 (by kernel_check_true)
private theorem p4020 : Holds shared 4020 4042 := @tile shared 4020 22 (by kernel_check_true)
private theorem p4042 : Holds shared 4042 4349 := @tile shared 4042 307 (by kernel_check_true)

theorem rows180 : Holds accept 3821 4349 := by
  rw [← shared_eq]
  exact (join (join (join p3821 (join p3840 p3858)) (join p3864 (join p3866 p3871))) (join (join p3883 (join p3966 p3980)) (join p4003 (join p4020 p4042))))

end Levine.RankFiveDoubleMarked
