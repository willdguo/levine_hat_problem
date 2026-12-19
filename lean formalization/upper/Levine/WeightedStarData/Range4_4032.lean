import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4032 : Holds accept 4032 4044 := @tile accept 4032 12 (by kernel_check_true)
private theorem w4_4044 : Holds accept 4044 4056 := @tile accept 4044 12 (by kernel_check_true)
private theorem w4_4056 : Holds accept 4056 4068 := @tile accept 4056 12 (by kernel_check_true)
private theorem w4_4068 : Holds accept 4068 4080 := @tile accept 4068 12 (by kernel_check_true)
private theorem w4_4080 : Holds accept 4080 4092 := @tile accept 4080 12 (by kernel_check_true)
private theorem w4_4092 : Holds accept 4092 4104 := @tile accept 4092 12 (by kernel_check_true)
private theorem w4_4104 : Holds accept 4104 4116 := @tile accept 4104 12 (by kernel_check_true)
private theorem w4_4116 : Holds accept 4116 4128 := @tile accept 4116 12 (by kernel_check_true)
private theorem w4_4128 : Holds accept 4128 4140 := @tile accept 4128 12 (by kernel_check_true)
private theorem w4_4140 : Holds accept 4140 4152 := @tile accept 4140 12 (by kernel_check_true)
private theorem w4_4152 : Holds accept 4152 4164 := @tile accept 4152 12 (by kernel_check_true)
private theorem w4_4164 : Holds accept 4164 4176 := @tile accept 4164 12 (by kernel_check_true)
private theorem w4_4176 : Holds accept 4176 4188 := @tile accept 4176 12 (by kernel_check_true)
private theorem w4_4188 : Holds accept 4188 4200 := @tile accept 4188 12 (by kernel_check_true)
private theorem w4_4200 : Holds accept 4200 4212 := @tile accept 4200 12 (by kernel_check_true)
private theorem w4_4212 : Holds accept 4212 4224 := @tile accept 4212 12 (by kernel_check_true)

theorem segment4_4032 : Holds (test 4) 4032 4224 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_4032 w4_4044) (join w4_4056 w4_4068)) (join (join w4_4080 w4_4092) (join w4_4104 w4_4116))) (join (join (join w4_4128 w4_4140) (join w4_4152 w4_4164)) (join (join w4_4176 w4_4188) (join w4_4200 w4_4212))))

end Levine.WeightedStarTests
