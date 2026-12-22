import Levine.RankFourUnsigned.Chart5234.Data

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test124 : Segment (table.fastSlot stop) 124 126 :=
  @segment _ 124 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart5234
