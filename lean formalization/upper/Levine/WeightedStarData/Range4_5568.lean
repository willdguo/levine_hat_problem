import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5568 : Holds accept 5568 5580 := @tile accept 5568 12 (by kernel_check_true)
private theorem w4_5580 : Holds accept 5580 5592 := @tile accept 5580 12 (by kernel_check_true)
private theorem w4_5592 : Holds accept 5592 5604 := @tile accept 5592 12 (by kernel_check_true)
private theorem w4_5604 : Holds accept 5604 5616 := @tile accept 5604 12 (by kernel_check_true)
private theorem w4_5616 : Holds accept 5616 5628 := @tile accept 5616 12 (by kernel_check_true)
private theorem w4_5628 : Holds accept 5628 5640 := @tile accept 5628 12 (by kernel_check_true)
private theorem w4_5640 : Holds accept 5640 5652 := @tile accept 5640 12 (by kernel_check_true)
private theorem w4_5652 : Holds accept 5652 5664 := @tile accept 5652 12 (by kernel_check_true)
private theorem w4_5664 : Holds accept 5664 5676 := @tile accept 5664 12 (by kernel_check_true)
private theorem w4_5676 : Holds accept 5676 5688 := @tile accept 5676 12 (by kernel_check_true)
private theorem w4_5688 : Holds accept 5688 5700 := @tile accept 5688 12 (by kernel_check_true)
private theorem w4_5700 : Holds accept 5700 5712 := @tile accept 5700 12 (by kernel_check_true)
private theorem w4_5712 : Holds accept 5712 5724 := @tile accept 5712 12 (by kernel_check_true)
private theorem w4_5724 : Holds accept 5724 5736 := @tile accept 5724 12 (by kernel_check_true)
private theorem w4_5736 : Holds accept 5736 5748 := @tile accept 5736 12 (by kernel_check_true)
private theorem w4_5748 : Holds accept 5748 5760 := @tile accept 5748 12 (by kernel_check_true)

theorem segment4_5568 : Holds (test 4) 5568 5760 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_5568 w4_5580) (join w4_5592 w4_5604)) (join (join w4_5616 w4_5628) (join w4_5640 w4_5652))) (join (join (join w4_5664 w4_5676) (join w4_5688 w4_5700)) (join (join w4_5712 w4_5724) (join w4_5736 w4_5748))))

end Levine.WeightedStarTests
