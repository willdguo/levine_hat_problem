import Levine.RankFourUnsigned.Chart5234.Slot16
import Levine.RankFourUnsigned.Chart5234.Slot18
import Levine.RankFourUnsigned.Chart5234.Slot20
import Levine.RankFourUnsigned.Chart5234.Slot22
import Levine.RankFourUnsigned.Chart5234.Slot24
import Levine.RankFourUnsigned.Chart5234.Slot26
import Levine.RankFourUnsigned.Chart5234.Slot28
import Levine.RankFourUnsigned.Chart5234.Slot30

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range16 : Segment (table.fastSlot stop) 16 32 :=
  (combine (combine (combine test16 test18) (combine test20 test22)) (combine (combine test24 test26) (combine test28 test30)))

end Levine.RankFourUnsigned.Chart5234
