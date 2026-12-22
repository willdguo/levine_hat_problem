import Levine.RankFourUnsigned.Chart5234.Data

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test32 : Segment (table.fastSlot stop) 32 34 :=
  @segment _ 32 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart5234
