import Levine.RankFourUnsigned.Chart5648.Data

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test32 : Segment (table.targetSlot allowed stop) 32 34 :=
  @segment _ 32 2 (by kernel_check_true)

private theorem test34 : Segment (table.targetSlot allowed stop) 34 36 :=
  @segment _ 34 2 (by kernel_check_true)

private theorem test36 : Segment (table.targetSlot allowed stop) 36 38 :=
  @segment _ 36 2 (by kernel_check_true)

private theorem test38 : Segment (table.targetSlot allowed stop) 38 40 :=
  @segment _ 38 2 (by kernel_check_true)

private theorem test40 : Segment (table.targetSlot allowed stop) 40 42 :=
  @segment _ 40 2 (by kernel_check_true)

private theorem test42 : Segment (table.targetSlot allowed stop) 42 44 :=
  @segment _ 42 2 (by kernel_check_true)

private theorem test44 : Segment (table.targetSlot allowed stop) 44 46 :=
  @segment _ 44 2 (by kernel_check_true)

private theorem test46 : Segment (table.targetSlot allowed stop) 46 48 :=
  @segment _ 46 2 (by kernel_check_true)

theorem range32 : Segment (table.targetSlot allowed stop) 32 48 :=
  (combine (combine (combine test32 test34) (combine test36 test38)) (combine (combine test40 test42) (combine test44 test46)))

end Levine.RankFourUnsigned.Chart5648
