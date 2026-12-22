import Levine.RankFourUnsigned.Chart4225.Data

namespace Levine.RankFourUnsigned.Chart4225
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test16 : Segment (table.quickSlot4 allowed stop) 16 18 :=
  @segment _ 16 2 (by kernel_check_true)

private theorem test18 : Segment (table.quickSlot4 allowed stop) 18 20 :=
  @segment _ 18 2 (by kernel_check_true)

private theorem test20 : Segment (table.quickSlot4 allowed stop) 20 22 :=
  @segment _ 20 2 (by kernel_check_true)

private theorem test22 : Segment (table.quickSlot4 allowed stop) 22 24 :=
  @segment _ 22 2 (by kernel_check_true)

private theorem test24 : Segment (table.quickSlot4 allowed stop) 24 26 :=
  @segment _ 24 2 (by kernel_check_true)

private theorem test26 : Segment (table.quickSlot4 allowed stop) 26 28 :=
  @segment _ 26 2 (by kernel_check_true)

private theorem test28 : Segment (table.quickSlot4 allowed stop) 28 30 :=
  @segment _ 28 2 (by kernel_check_true)

private theorem test30 : Segment (table.quickSlot4 allowed stop) 30 32 :=
  @segment _ 30 2 (by kernel_check_true)

theorem range16 : Segment (table.quickSlot4 allowed stop) 16 32 :=
  (combine (combine (combine test16 test18) (combine test20 test22)) (combine (combine test24 test26) (combine test28 test30)))

end Levine.RankFourUnsigned.Chart4225
