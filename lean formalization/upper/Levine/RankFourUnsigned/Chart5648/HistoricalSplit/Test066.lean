import Levine.GraphSpanFlatPop4
import Levine.RankFourUnsigned.Chart5648.Data

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem splitTest66 : Segment (table.targetSlot allowed stop) 66 68 := by
  rw [← table.quickSlot4_eq]
  exact @segment _ 66 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart5648
