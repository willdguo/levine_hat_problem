import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test064
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test066
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test068
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test070
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test072
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test074
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test076
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test078

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test64 : Segment (table.targetSlot allowed stop) 64 66 := splitTest64

private theorem test66 : Segment (table.targetSlot allowed stop) 66 68 := splitTest66

private theorem test68 : Segment (table.targetSlot allowed stop) 68 70 := splitTest68

private theorem test70 : Segment (table.targetSlot allowed stop) 70 72 := splitTest70

private theorem test72 : Segment (table.targetSlot allowed stop) 72 74 := splitTest72

private theorem test74 : Segment (table.targetSlot allowed stop) 74 76 := splitTest74

private theorem test76 : Segment (table.targetSlot allowed stop) 76 78 := splitTest76

private theorem test78 : Segment (table.targetSlot allowed stop) 78 80 := splitTest78

theorem range64 : Segment (table.targetSlot allowed stop) 64 80 :=
  (combine (combine (combine test64 test66) (combine test68 test70)) (combine (combine test72 test74) (combine test76 test78)))

end Levine.RankFourUnsigned.Chart5648
