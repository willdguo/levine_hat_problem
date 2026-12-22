import Levine.RankFourUnsigned.Chart2369.Slot80
import Levine.RankFourUnsigned.Chart2369.Slot82
import Levine.RankFourUnsigned.Chart2369.Slot84
import Levine.RankFourUnsigned.Chart2369.Slot86
import Levine.RankFourUnsigned.Chart2369.Slot88
import Levine.RankFourUnsigned.Chart2369.Slot90
import Levine.RankFourUnsigned.Chart2369.Slot92
import Levine.RankFourUnsigned.Chart2369.Slot94

namespace Levine.RankFourUnsigned.Chart2369
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range80 : Segment (table.fastSlot stop) 80 96 :=
  (combine (combine (combine test80 test82) (combine test84 test86)) (combine (combine test88 test90) (combine test92 test94)))

end Levine.RankFourUnsigned.Chart2369
