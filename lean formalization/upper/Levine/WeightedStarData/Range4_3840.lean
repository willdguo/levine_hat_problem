import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_3840 : Holds accept 3840 3852 := @tile accept 3840 12 (by kernel_check_true)
private theorem w4_3852 : Holds accept 3852 3864 := @tile accept 3852 12 (by kernel_check_true)
private theorem w4_3864 : Holds accept 3864 3876 := @tile accept 3864 12 (by kernel_check_true)
private theorem w4_3876 : Holds accept 3876 3888 := @tile accept 3876 12 (by kernel_check_true)
private theorem w4_3888 : Holds accept 3888 3900 := @tile accept 3888 12 (by kernel_check_true)
private theorem w4_3900 : Holds accept 3900 3912 := @tile accept 3900 12 (by kernel_check_true)
private theorem w4_3912 : Holds accept 3912 3924 := @tile accept 3912 12 (by kernel_check_true)
private theorem w4_3924 : Holds accept 3924 3936 := @tile accept 3924 12 (by kernel_check_true)
private theorem w4_3936 : Holds accept 3936 3948 := @tile accept 3936 12 (by kernel_check_true)
private theorem w4_3948 : Holds accept 3948 3960 := @tile accept 3948 12 (by kernel_check_true)
private theorem w4_3960 : Holds accept 3960 3972 := @tile accept 3960 12 (by kernel_check_true)
private theorem w4_3972 : Holds accept 3972 3984 := @tile accept 3972 12 (by kernel_check_true)
private theorem w4_3984 : Holds accept 3984 3996 := @tile accept 3984 12 (by kernel_check_true)
private theorem w4_3996 : Holds accept 3996 4008 := @tile accept 3996 12 (by kernel_check_true)
private theorem w4_4008 : Holds accept 4008 4020 := @tile accept 4008 12 (by kernel_check_true)
private theorem w4_4020 : Holds accept 4020 4032 := @tile accept 4020 12 (by kernel_check_true)

theorem segment4_3840 : Holds (test 4) 3840 4032 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_3840 w4_3852) (join w4_3864 w4_3876)) (join (join w4_3888 w4_3900) (join w4_3912 w4_3924))) (join (join (join w4_3936 w4_3948) (join w4_3960 w4_3972)) (join (join w4_3984 w4_3996) (join w4_4008 w4_4020))))

end Levine.WeightedStarTests
