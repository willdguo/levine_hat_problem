import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4224 : Holds accept 4224 4236 := @tile accept 4224 12 (by kernel_check_true)
private theorem w4_4236 : Holds accept 4236 4248 := @tile accept 4236 12 (by kernel_check_true)
private theorem w4_4248 : Holds accept 4248 4260 := @tile accept 4248 12 (by kernel_check_true)
private theorem w4_4260 : Holds accept 4260 4272 := @tile accept 4260 12 (by kernel_check_true)
private theorem w4_4272 : Holds accept 4272 4284 := @tile accept 4272 12 (by kernel_check_true)
private theorem w4_4284 : Holds accept 4284 4296 := @tile accept 4284 12 (by kernel_check_true)
private theorem w4_4296 : Holds accept 4296 4308 := @tile accept 4296 12 (by kernel_check_true)
private theorem w4_4308 : Holds accept 4308 4320 := @tile accept 4308 12 (by kernel_check_true)
private theorem w4_4320 : Holds accept 4320 4332 := @tile accept 4320 12 (by kernel_check_true)
private theorem w4_4332 : Holds accept 4332 4344 := @tile accept 4332 12 (by kernel_check_true)
private theorem w4_4344 : Holds accept 4344 4356 := @tile accept 4344 12 (by kernel_check_true)
private theorem w4_4356 : Holds accept 4356 4368 := @tile accept 4356 12 (by kernel_check_true)
private theorem w4_4368 : Holds accept 4368 4380 := @tile accept 4368 12 (by kernel_check_true)
private theorem w4_4380 : Holds accept 4380 4392 := @tile accept 4380 12 (by kernel_check_true)
private theorem w4_4392 : Holds accept 4392 4404 := @tile accept 4392 12 (by kernel_check_true)
private theorem w4_4404 : Holds accept 4404 4416 := @tile accept 4404 12 (by kernel_check_true)

theorem segment4_4224 : Holds (test 4) 4224 4416 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_4224 w4_4236) (join w4_4248 w4_4260)) (join (join w4_4272 w4_4284) (join w4_4296 w4_4308))) (join (join (join w4_4320 w4_4332) (join w4_4344 w4_4356)) (join (join w4_4368 w4_4380) (join w4_4392 w4_4404))))

end Levine.WeightedStarTests
