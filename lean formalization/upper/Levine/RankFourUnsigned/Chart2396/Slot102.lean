import Levine.RankFourUnsigned.Chart2396.Data

namespace Levine.RankFourUnsigned.Chart2396
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test102 : Segment (table.fastSlot stop) 102 104 :=
  @segment _ 102 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart2396
