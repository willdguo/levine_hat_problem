import Levine.RankFourUnsigned.Chart5644.Data

namespace Levine.RankFourUnsigned.Chart5644
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test112 : Segment (table.quickSlot4 allowed stop) 112 114 :=
  @segment _ 112 2 (by kernel_check_true)

private theorem test114 : Segment (table.quickSlot4 allowed stop) 114 116 :=
  @segment _ 114 2 (by kernel_check_true)

private theorem test116 : Segment (table.quickSlot4 allowed stop) 116 118 :=
  @segment _ 116 2 (by kernel_check_true)

private theorem test118 : Segment (table.quickSlot4 allowed stop) 118 120 :=
  @segment _ 118 2 (by kernel_check_true)

private theorem test120 : Segment (table.quickSlot4 allowed stop) 120 122 :=
  @segment _ 120 2 (by kernel_check_true)

private theorem test122 : Segment (table.quickSlot4 allowed stop) 122 124 :=
  @segment _ 122 2 (by kernel_check_true)

private theorem test124 : Segment (table.quickSlot4 allowed stop) 124 126 :=
  @segment _ 124 2 (by kernel_check_true)

private theorem test126 : Segment (table.quickSlot4 allowed stop) 126 128 :=
  @segment _ 126 2 (by kernel_check_true)

theorem range112 : Segment (table.quickSlot4 allowed stop) 112 128 :=
  (combine (combine (combine test112 test114) (combine test116 test118)) (combine (combine test120 test122) (combine test124 test126)))

end Levine.RankFourUnsigned.Chart5644
