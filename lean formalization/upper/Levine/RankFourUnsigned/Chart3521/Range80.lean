import Levine.RankFourUnsigned.Chart3521.Slot80
import Levine.RankFourUnsigned.Chart3521.Slot82
import Levine.RankFourUnsigned.Chart3521.Slot84
import Levine.RankFourUnsigned.Chart3521.Slot86
import Levine.RankFourUnsigned.Chart3521.Slot88
import Levine.RankFourUnsigned.Chart3521.Slot90
import Levine.RankFourUnsigned.Chart3521.Slot92
import Levine.RankFourUnsigned.Chart3521.Slot94

namespace Levine.RankFourUnsigned.Chart3521
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range80 : Segment (table.fastSlot stop) 80 96 :=
  (combine (combine (combine test80 test82) (combine test84 test86)) (combine (combine test88 test90) (combine test92 test94)))

end Levine.RankFourUnsigned.Chart3521
