import Levine.RankFourUnsigned.Chart4225.Data

namespace Levine.RankFourUnsigned.Chart4225
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test48 : Segment (table.quickSlot4 allowed stop) 48 50 :=
  @segment _ 48 2 (by kernel_check_true)

private theorem test50 : Segment (table.quickSlot4 allowed stop) 50 52 :=
  @segment _ 50 2 (by kernel_check_true)

private theorem test52 : Segment (table.quickSlot4 allowed stop) 52 54 :=
  @segment _ 52 2 (by kernel_check_true)

private theorem test54 : Segment (table.quickSlot4 allowed stop) 54 56 :=
  @segment _ 54 2 (by kernel_check_true)

private theorem test56 : Segment (table.quickSlot4 allowed stop) 56 58 :=
  @segment _ 56 2 (by kernel_check_true)

private theorem test58 : Segment (table.quickSlot4 allowed stop) 58 60 :=
  @segment _ 58 2 (by kernel_check_true)

private theorem test60 : Segment (table.quickSlot4 allowed stop) 60 62 :=
  @segment _ 60 2 (by kernel_check_true)

private theorem test62 : Segment (table.quickSlot4 allowed stop) 62 64 :=
  @segment _ 62 2 (by kernel_check_true)

theorem range48 : Segment (table.quickSlot4 allowed stop) 48 64 :=
  (combine (combine (combine test48 test50) (combine test52 test54)) (combine (combine test56 test58) (combine test60 test62)))

end Levine.RankFourUnsigned.Chart4225
