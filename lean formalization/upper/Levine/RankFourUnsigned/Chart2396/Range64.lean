import Levine.RankFourUnsigned.Chart2396.Slot64
import Levine.RankFourUnsigned.Chart2396.Slot66
import Levine.RankFourUnsigned.Chart2396.Slot68
import Levine.RankFourUnsigned.Chart2396.Slot70
import Levine.RankFourUnsigned.Chart2396.Slot72
import Levine.RankFourUnsigned.Chart2396.Slot74
import Levine.RankFourUnsigned.Chart2396.Slot76
import Levine.RankFourUnsigned.Chart2396.Slot78

namespace Levine.RankFourUnsigned.Chart2396
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range64 : Segment (table.fastSlot stop) 64 80 :=
  (combine (combine (combine test64 test66) (combine test68 test70)) (combine (combine test72 test74) (combine test76 test78)))

end Levine.RankFourUnsigned.Chart2396
