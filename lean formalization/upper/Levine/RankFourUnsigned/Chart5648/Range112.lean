import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test112
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test114
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test116
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test118
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test120
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test122
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test124
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test126

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test112 : Segment (table.targetSlot allowed stop) 112 114 := splitTest112

private theorem test114 : Segment (table.targetSlot allowed stop) 114 116 := splitTest114

private theorem test116 : Segment (table.targetSlot allowed stop) 116 118 := splitTest116

private theorem test118 : Segment (table.targetSlot allowed stop) 118 120 := splitTest118

private theorem test120 : Segment (table.targetSlot allowed stop) 120 122 := splitTest120

private theorem test122 : Segment (table.targetSlot allowed stop) 122 124 := splitTest122

private theorem test124 : Segment (table.targetSlot allowed stop) 124 126 := splitTest124

private theorem test126 : Segment (table.targetSlot allowed stop) 126 128 := splitTest126

theorem range112 : Segment (table.targetSlot allowed stop) 112 128 :=
  (combine (combine (combine test112 test114) (combine test116 test118)) (combine (combine test120 test122) (combine test124 test126)))

end Levine.RankFourUnsigned.Chart5648
