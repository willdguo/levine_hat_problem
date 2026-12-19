import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4416 : Holds accept 4416 4428 := @tile accept 4416 12 (by kernel_check_true)
private theorem w4_4428 : Holds accept 4428 4440 := @tile accept 4428 12 (by kernel_check_true)
private theorem w4_4440 : Holds accept 4440 4452 := @tile accept 4440 12 (by kernel_check_true)
private theorem w4_4452 : Holds accept 4452 4464 := @tile accept 4452 12 (by kernel_check_true)
private theorem w4_4464 : Holds accept 4464 4476 := @tile accept 4464 12 (by kernel_check_true)
private theorem w4_4476 : Holds accept 4476 4488 := @tile accept 4476 12 (by kernel_check_true)
private theorem w4_4488 : Holds accept 4488 4500 := @tile accept 4488 12 (by kernel_check_true)
private theorem w4_4500 : Holds accept 4500 4512 := @tile accept 4500 12 (by kernel_check_true)
private theorem w4_4512 : Holds accept 4512 4524 := @tile accept 4512 12 (by kernel_check_true)
private theorem w4_4524 : Holds accept 4524 4536 := @tile accept 4524 12 (by kernel_check_true)
private theorem w4_4536 : Holds accept 4536 4548 := @tile accept 4536 12 (by kernel_check_true)
private theorem w4_4548 : Holds accept 4548 4560 := @tile accept 4548 12 (by kernel_check_true)
private theorem w4_4560 : Holds accept 4560 4572 := @tile accept 4560 12 (by kernel_check_true)
private theorem w4_4572 : Holds accept 4572 4584 := @tile accept 4572 12 (by kernel_check_true)
private theorem w4_4584 : Holds accept 4584 4596 := @tile accept 4584 12 (by kernel_check_true)
private theorem w4_4596 : Holds accept 4596 4608 := @tile accept 4596 12 (by kernel_check_true)

theorem segment4_4416 : Holds (test 4) 4416 4608 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_4416 w4_4428) (join w4_4440 w4_4452)) (join (join w4_4464 w4_4476) (join w4_4488 w4_4500))) (join (join (join w4_4512 w4_4524) (join w4_4536 w4_4548)) (join (join w4_4560 w4_4572) (join w4_4584 w4_4596))))

end Levine.WeightedStarTests
