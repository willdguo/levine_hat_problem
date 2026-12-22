import Levine.RankFourUnsigned.Chart3521.Data

namespace Levine.RankFourUnsigned.Chart3521
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test66 : Segment (table.fastSlot stop) 66 68 :=
  @segment _ 66 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart3521
