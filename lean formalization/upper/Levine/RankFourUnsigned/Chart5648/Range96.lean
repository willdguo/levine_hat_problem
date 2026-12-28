import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test096
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test098
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test100
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test102
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test104
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test106
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test108
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test110

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test96 : Segment (table.targetSlot allowed stop) 96 98 := splitTest96

private theorem test98 : Segment (table.targetSlot allowed stop) 98 100 := splitTest98

private theorem test100 : Segment (table.targetSlot allowed stop) 100 102 := splitTest100

private theorem test102 : Segment (table.targetSlot allowed stop) 102 104 := splitTest102

private theorem test104 : Segment (table.targetSlot allowed stop) 104 106 := splitTest104

private theorem test106 : Segment (table.targetSlot allowed stop) 106 108 := splitTest106

private theorem test108 : Segment (table.targetSlot allowed stop) 108 110 := splitTest108

private theorem test110 : Segment (table.targetSlot allowed stop) 110 112 := splitTest110

theorem range96 : Segment (table.targetSlot allowed stop) 96 112 :=
  (combine (combine (combine test96 test98) (combine test100 test102)) (combine (combine test104 test106) (combine test108 test110)))

end Levine.RankFourUnsigned.Chart5648
