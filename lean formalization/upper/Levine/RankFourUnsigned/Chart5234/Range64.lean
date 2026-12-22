import Levine.RankFourUnsigned.Chart5234.Slot64
import Levine.RankFourUnsigned.Chart5234.Slot66
import Levine.RankFourUnsigned.Chart5234.Slot68
import Levine.RankFourUnsigned.Chart5234.Slot70
import Levine.RankFourUnsigned.Chart5234.Slot72
import Levine.RankFourUnsigned.Chart5234.Slot74
import Levine.RankFourUnsigned.Chart5234.Slot76
import Levine.RankFourUnsigned.Chart5234.Slot78

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range64 : Segment (table.fastSlot stop) 64 80 :=
  (combine (combine (combine test64 test66) (combine test68 test70)) (combine (combine test72 test74) (combine test76 test78)))

end Levine.RankFourUnsigned.Chart5234
