import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test080
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test082
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test084
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test086
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test088
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test090
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test092
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test094

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test80 : Segment (table.targetSlot allowed stop) 80 82 := splitTest80

private theorem test82 : Segment (table.targetSlot allowed stop) 82 84 := splitTest82

private theorem test84 : Segment (table.targetSlot allowed stop) 84 86 := splitTest84

private theorem test86 : Segment (table.targetSlot allowed stop) 86 88 := splitTest86

private theorem test88 : Segment (table.targetSlot allowed stop) 88 90 := splitTest88

private theorem test90 : Segment (table.targetSlot allowed stop) 90 92 := splitTest90

private theorem test92 : Segment (table.targetSlot allowed stop) 92 94 := splitTest92

private theorem test94 : Segment (table.targetSlot allowed stop) 94 96 := splitTest94

theorem range80 : Segment (table.targetSlot allowed stop) 80 96 :=
  (combine (combine (combine test80 test82) (combine test84 test86)) (combine (combine test88 test90) (combine test92 test94)))

end Levine.RankFourUnsigned.Chart5648
