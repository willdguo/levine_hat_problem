import Levine.RankFourUnsigned.Chart5644.Data

namespace Levine.RankFourUnsigned.Chart5644
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test96 : Segment (table.quickSlot4 allowed stop) 96 98 :=
  @segment _ 96 2 (by kernel_check_true)

private theorem test98 : Segment (table.quickSlot4 allowed stop) 98 100 :=
  @segment _ 98 2 (by kernel_check_true)

private theorem test100 : Segment (table.quickSlot4 allowed stop) 100 102 :=
  @segment _ 100 2 (by kernel_check_true)

private theorem test102 : Segment (table.quickSlot4 allowed stop) 102 104 :=
  @segment _ 102 2 (by kernel_check_true)

private theorem test104 : Segment (table.quickSlot4 allowed stop) 104 106 :=
  @segment _ 104 2 (by kernel_check_true)

private theorem test106 : Segment (table.quickSlot4 allowed stop) 106 108 :=
  @segment _ 106 2 (by kernel_check_true)

private theorem test108 : Segment (table.quickSlot4 allowed stop) 108 110 :=
  @segment _ 108 2 (by kernel_check_true)

private theorem test110 : Segment (table.quickSlot4 allowed stop) 110 112 :=
  @segment _ 110 2 (by kernel_check_true)

theorem range96 : Segment (table.quickSlot4 allowed stop) 96 112 :=
  (combine (combine (combine test96 test98) (combine test100 test102)) (combine (combine test104 test106) (combine test108 test110)))

end Levine.RankFourUnsigned.Chart5644
