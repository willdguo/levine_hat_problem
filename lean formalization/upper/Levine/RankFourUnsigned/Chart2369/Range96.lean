import Levine.RankFourUnsigned.Chart2369.Slot96
import Levine.RankFourUnsigned.Chart2369.Slot98
import Levine.RankFourUnsigned.Chart2369.Slot100
import Levine.RankFourUnsigned.Chart2369.Slot102
import Levine.RankFourUnsigned.Chart2369.Slot104
import Levine.RankFourUnsigned.Chart2369.Slot106
import Levine.RankFourUnsigned.Chart2369.Slot108
import Levine.RankFourUnsigned.Chart2369.Slot110

namespace Levine.RankFourUnsigned.Chart2369
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range96 : Segment (table.fastSlot stop) 96 112 :=
  (combine (combine (combine test96 test98) (combine test100 test102)) (combine (combine test104 test106) (combine test108 test110)))

end Levine.RankFourUnsigned.Chart2369
