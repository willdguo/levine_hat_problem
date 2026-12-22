import Levine.RankFourUnsigned.Chart5234.Data

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test42 : Segment (table.fastSlot stop) 42 44 :=
  @segment _ 42 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart5234
