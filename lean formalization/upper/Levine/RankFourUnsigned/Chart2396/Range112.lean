import Levine.RankFourUnsigned.Chart2396.Slot112
import Levine.RankFourUnsigned.Chart2396.Slot114
import Levine.RankFourUnsigned.Chart2396.Slot116
import Levine.RankFourUnsigned.Chart2396.Slot118
import Levine.RankFourUnsigned.Chart2396.Slot120
import Levine.RankFourUnsigned.Chart2396.Slot122
import Levine.RankFourUnsigned.Chart2396.Slot124
import Levine.RankFourUnsigned.Chart2396.Slot126

namespace Levine.RankFourUnsigned.Chart2396
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem range112 : Segment (table.fastSlot stop) 112 128 :=
  (combine (combine (combine test112 test114) (combine test116 test118)) (combine (combine test120 test122) (combine test124 test126)))

end Levine.RankFourUnsigned.Chart2396
