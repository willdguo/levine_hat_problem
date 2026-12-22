import Levine.RankFourUnsigned.Chart2369.Slot32
import Levine.RankFourUnsigned.Chart2369.Slot34
import Levine.RankFourUnsigned.Chart2369.Slot36
import Levine.RankFourUnsigned.Chart2369.Slot38
import Levine.RankFourUnsigned.Chart2369.Slot40
import Levine.RankFourUnsigned.Chart2369.Slot42
import Levine.RankFourUnsigned.Chart2369.Slot44
import Levine.RankFourUnsigned.Chart2369.Slot46

namespace Levine.RankFourUnsigned.Chart2369
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range32 : Segment (table.fastSlot stop) 32 48 :=
  (combine (combine (combine test32 test34) (combine test36 test38)) (combine (combine test40 test42) (combine test44 test46)))

end Levine.RankFourUnsigned.Chart2369
