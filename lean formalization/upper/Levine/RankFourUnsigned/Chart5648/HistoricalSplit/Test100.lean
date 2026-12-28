import Levine.GraphSpanFlatPop4
import Levine.RankFourUnsigned.Chart5648.Data

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem splitTest100 : Segment (table.targetSlot allowed stop) 100 102 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 100 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart5648
