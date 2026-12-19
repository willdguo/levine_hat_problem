import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4992 : Holds accept 4992 5004 := @tile accept 4992 12 (by kernel_check_true)
private theorem w4_5004 : Holds accept 5004 5016 := @tile accept 5004 12 (by kernel_check_true)
private theorem w4_5016 : Holds accept 5016 5028 := @tile accept 5016 12 (by kernel_check_true)
private theorem w4_5028 : Holds accept 5028 5040 := @tile accept 5028 12 (by kernel_check_true)
private theorem w4_5040 : Holds accept 5040 5052 := @tile accept 5040 12 (by kernel_check_true)
private theorem w4_5052 : Holds accept 5052 5064 := @tile accept 5052 12 (by kernel_check_true)
private theorem w4_5064 : Holds accept 5064 5076 := @tile accept 5064 12 (by kernel_check_true)
private theorem w4_5076 : Holds accept 5076 5088 := @tile accept 5076 12 (by kernel_check_true)
private theorem w4_5088 : Holds accept 5088 5100 := @tile accept 5088 12 (by kernel_check_true)
private theorem w4_5100 : Holds accept 5100 5112 := @tile accept 5100 12 (by kernel_check_true)
private theorem w4_5112 : Holds accept 5112 5124 := @tile accept 5112 12 (by kernel_check_true)
private theorem w4_5124 : Holds accept 5124 5136 := @tile accept 5124 12 (by kernel_check_true)
private theorem w4_5136 : Holds accept 5136 5148 := @tile accept 5136 12 (by kernel_check_true)
private theorem w4_5148 : Holds accept 5148 5160 := @tile accept 5148 12 (by kernel_check_true)
private theorem w4_5160 : Holds accept 5160 5172 := @tile accept 5160 12 (by kernel_check_true)
private theorem w4_5172 : Holds accept 5172 5184 := @tile accept 5172 12 (by kernel_check_true)

theorem segment4_4992 : Holds (test 4) 4992 5184 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_4992 w4_5004) (join w4_5016 w4_5028)) (join (join w4_5040 w4_5052) (join w4_5064 w4_5076))) (join (join (join w4_5088 w4_5100) (join w4_5112 w4_5124)) (join (join w4_5136 w4_5148) (join w4_5160 w4_5172))))

end Levine.WeightedStarTests
