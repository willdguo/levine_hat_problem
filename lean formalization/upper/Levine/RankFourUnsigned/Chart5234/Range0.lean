import Levine.RankFourUnsigned.Chart5234.Slot0
import Levine.RankFourUnsigned.Chart5234.Slot2
import Levine.RankFourUnsigned.Chart5234.Slot4
import Levine.RankFourUnsigned.Chart5234.Slot6
import Levine.RankFourUnsigned.Chart5234.Slot8
import Levine.RankFourUnsigned.Chart5234.Slot10
import Levine.RankFourUnsigned.Chart5234.Slot12
import Levine.RankFourUnsigned.Chart5234.Slot14

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range0 : Segment (table.fastSlot stop) 0 16 :=
  (combine (combine (combine test0 test2) (combine test4 test6)) (combine (combine test8 test10) (combine test12 test14)))

end Levine.RankFourUnsigned.Chart5234
