import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test016
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test018
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test020
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test022
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test024
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test026
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test028
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test030

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test16 : Segment (table.targetSlot allowed stop) 16 18 := splitTest16

private theorem test18 : Segment (table.targetSlot allowed stop) 18 20 := splitTest18

private theorem test20 : Segment (table.targetSlot allowed stop) 20 22 := splitTest20

private theorem test22 : Segment (table.targetSlot allowed stop) 22 24 := splitTest22

private theorem test24 : Segment (table.targetSlot allowed stop) 24 26 := splitTest24

private theorem test26 : Segment (table.targetSlot allowed stop) 26 28 := splitTest26

private theorem test28 : Segment (table.targetSlot allowed stop) 28 30 := splitTest28

private theorem test30 : Segment (table.targetSlot allowed stop) 30 32 := splitTest30

theorem range16 : Segment (table.targetSlot allowed stop) 16 32 :=
  (combine (combine (combine test16 test18) (combine test20 test22)) (combine (combine test24 test26) (combine test28 test30)))

end Levine.RankFourUnsigned.Chart5648
