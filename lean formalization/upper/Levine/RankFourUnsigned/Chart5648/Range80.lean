import Levine.RankFourUnsigned.Chart5648.Data

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test80 : Segment (table.targetSlot allowed stop) 80 82 :=
  @segment _ 80 2 (by kernel_check_true)

private theorem test82 : Segment (table.targetSlot allowed stop) 82 84 :=
  @segment _ 82 2 (by kernel_check_true)

private theorem test84 : Segment (table.targetSlot allowed stop) 84 86 :=
  @segment _ 84 2 (by kernel_check_true)

private theorem test86 : Segment (table.targetSlot allowed stop) 86 88 :=
  @segment _ 86 2 (by kernel_check_true)

private theorem test88 : Segment (table.targetSlot allowed stop) 88 90 :=
  @segment _ 88 2 (by kernel_check_true)

private theorem test90 : Segment (table.targetSlot allowed stop) 90 92 :=
  @segment _ 90 2 (by kernel_check_true)

private theorem test92 : Segment (table.targetSlot allowed stop) 92 94 :=
  @segment _ 92 2 (by kernel_check_true)

private theorem test94 : Segment (table.targetSlot allowed stop) 94 96 :=
  @segment _ 94 2 (by kernel_check_true)

theorem range80 : Segment (table.targetSlot allowed stop) 80 96 :=
  (combine (combine (combine test80 test82) (combine test84 test86)) (combine (combine test88 test90) (combine test92 test94)))

end Levine.RankFourUnsigned.Chart5648
