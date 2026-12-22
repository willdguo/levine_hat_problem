import Levine.RankFourUnsigned.Chart2369.Data

namespace Levine.RankFourUnsigned.Chart2369
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test52 : Segment (table.fastSlot stop) 52 54 :=
  @segment _ 52 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart2369
