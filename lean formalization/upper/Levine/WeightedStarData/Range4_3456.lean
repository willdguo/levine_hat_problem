import Levine.WeightedStarQuick

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_3456 : Holds (test 4) 3456 3468 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3456 12 (by kernel_check_true)
private theorem w4_3468 : Holds (test 4) 3468 3480 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3468 12 (by kernel_check_true)
private theorem w4_3480 : Holds (test 4) 3480 3492 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3480 12 (by kernel_check_true)
private theorem w4_3492 : Holds (test 4) 3492 3504 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3492 12 (by kernel_check_true)
private theorem w4_3504 : Holds (test 4) 3504 3516 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3504 12 (by kernel_check_true)
private theorem w4_3516 : Holds (test 4) 3516 3528 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3516 12 (by kernel_check_true)
private theorem w4_3528 : Holds (test 4) 3528 3540 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3528 12 (by kernel_check_true)
private theorem w4_3540 : Holds (test 4) 3540 3552 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3540 12 (by kernel_check_true)
private theorem w4_3552 : Holds (test 4) 3552 3564 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3552 12 (by kernel_check_true)
private theorem w4_3564 : Holds (test 4) 3564 3576 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3564 12 (by kernel_check_true)
private theorem w4_3576 : Holds (test 4) 3576 3588 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3576 12 (by kernel_check_true)
private theorem w4_3588 : Holds (test 4) 3588 3600 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3588 12 (by kernel_check_true)
private theorem w4_3600 : Holds (test 4) 3600 3612 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3600 12 (by kernel_check_true)
private theorem w4_3612 : Holds (test 4) 3612 3624 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3612 12 (by kernel_check_true)
private theorem w4_3624 : Holds (test 4) 3624 3636 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3624 12 (by kernel_check_true)
private theorem w4_3636 : Holds (test 4) 3636 3648 := by
  rw [← WeightedStarBudget.Fast.quickAccept_eq]
  exact @tile WeightedStarBudget.Fast.quickAccept 3636 12 (by kernel_check_true)

theorem segment4_3456 : Holds (test 4) 3456 3648 := (join (join (join (join w4_3456 w4_3468) (join w4_3480 w4_3492)) (join (join w4_3504 w4_3516) (join w4_3528 w4_3540))) (join (join (join w4_3552 w4_3564) (join w4_3576 w4_3588)) (join (join w4_3600 w4_3612) (join w4_3624 w4_3636))))

end Levine.WeightedStarTests
