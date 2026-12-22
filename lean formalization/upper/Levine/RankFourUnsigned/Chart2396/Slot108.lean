import Levine.RankFourUnsigned.Chart2396.Data

namespace Levine.RankFourUnsigned.Chart2396
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem test108 : Segment (table.fastSlot stop) 108 110 :=
  @segment _ 108 2 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart2396
