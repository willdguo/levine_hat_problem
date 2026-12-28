import Levine.GraphSpanFlatPop4
import Levine.RankFourUnsigned.Chart5648.Data

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test0 : Segment (table.targetSlot allowed stop) 0 2 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 0 2 (by kernel_check_true)

private theorem test2 : Segment (table.targetSlot allowed stop) 2 4 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 2 2 (by kernel_check_true)

private theorem test4 : Segment (table.targetSlot allowed stop) 4 6 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 4 2 (by kernel_check_true)

private theorem test6 : Segment (table.targetSlot allowed stop) 6 8 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 6 2 (by kernel_check_true)

private theorem test8 : Segment (table.targetSlot allowed stop) 8 10 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 8 2 (by kernel_check_true)

private theorem test10 : Segment (table.targetSlot allowed stop) 10 12 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 10 2 (by kernel_check_true)

private theorem test12 : Segment (table.targetSlot allowed stop) 12 14 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 12 2 (by kernel_check_true)

private theorem test14 : Segment (table.targetSlot allowed stop) 14 16 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 14 2 (by kernel_check_true)

theorem range0 : Segment (table.targetSlot allowed stop) 0 16 :=
  (combine (combine (combine test0 test2) (combine test4 test6)) (combine (combine test8 test10) (combine test12 test14)))

end Levine.RankFourUnsigned.Chart5648
