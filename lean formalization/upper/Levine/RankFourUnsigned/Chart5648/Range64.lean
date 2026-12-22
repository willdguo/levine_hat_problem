import Levine.RankFourUnsigned.Chart5648.Data

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test64 : Segment (table.targetSlot allowed stop) 64 66 :=
  @segment _ 64 2 (by kernel_check_true)

private theorem test66 : Segment (table.targetSlot allowed stop) 66 68 :=
  @segment _ 66 2 (by kernel_check_true)

private theorem test68 : Segment (table.targetSlot allowed stop) 68 70 :=
  @segment _ 68 2 (by kernel_check_true)

private theorem test70 : Segment (table.targetSlot allowed stop) 70 72 :=
  @segment _ 70 2 (by kernel_check_true)

private theorem test72 : Segment (table.targetSlot allowed stop) 72 74 :=
  @segment _ 72 2 (by kernel_check_true)

private theorem test74 : Segment (table.targetSlot allowed stop) 74 76 :=
  @segment _ 74 2 (by kernel_check_true)

private theorem test76 : Segment (table.targetSlot allowed stop) 76 78 :=
  @segment _ 76 2 (by kernel_check_true)

private theorem test78 : Segment (table.targetSlot allowed stop) 78 80 :=
  @segment _ 78 2 (by kernel_check_true)

theorem range64 : Segment (table.targetSlot allowed stop) 64 80 :=
  (combine (combine (combine test64 test66) (combine test68 test70)) (combine (combine test72 test74) (combine test76 test78)))

end Levine.RankFourUnsigned.Chart5648
