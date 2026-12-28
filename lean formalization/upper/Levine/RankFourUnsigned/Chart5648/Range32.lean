import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test032
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test034
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test036
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test038
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test040
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test042
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test044
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test046

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test32 : Segment (table.targetSlot allowed stop) 32 34 := splitTest32

private theorem test34 : Segment (table.targetSlot allowed stop) 34 36 := splitTest34

private theorem test36 : Segment (table.targetSlot allowed stop) 36 38 := splitTest36

private theorem test38 : Segment (table.targetSlot allowed stop) 38 40 := splitTest38

private theorem test40 : Segment (table.targetSlot allowed stop) 40 42 := splitTest40

private theorem test42 : Segment (table.targetSlot allowed stop) 42 44 := splitTest42

private theorem test44 : Segment (table.targetSlot allowed stop) 44 46 := splitTest44

private theorem test46 : Segment (table.targetSlot allowed stop) 46 48 := splitTest46

theorem range32 : Segment (table.targetSlot allowed stop) 32 48 :=
  (combine (combine (combine test32 test34) (combine test36 test38)) (combine (combine test40 test42) (combine test44 test46)))

end Levine.RankFourUnsigned.Chart5648
