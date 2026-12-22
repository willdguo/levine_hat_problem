import Levine.RankFourUnsigned.Chart5234.Slot48
import Levine.RankFourUnsigned.Chart5234.Slot50
import Levine.RankFourUnsigned.Chart5234.Slot52
import Levine.RankFourUnsigned.Chart5234.Slot54
import Levine.RankFourUnsigned.Chart5234.Slot56
import Levine.RankFourUnsigned.Chart5234.Slot58
import Levine.RankFourUnsigned.Chart5234.Slot60
import Levine.RankFourUnsigned.Chart5234.Slot62

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range48 : Segment (table.fastSlot stop) 48 64 :=
  (combine (combine (combine test48 test50) (combine test52 test54)) (combine (combine test56 test58) (combine test60 test62)))

end Levine.RankFourUnsigned.Chart5234
