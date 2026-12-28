import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test048
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test050
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test052
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test054
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test056
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test058
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test060
import Levine.RankFourUnsigned.Chart5648.HistoricalSplit.Test062

namespace Levine.RankFourUnsigned.Chart5648
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem test48 : Segment (table.targetSlot allowed stop) 48 50 := splitTest48

private theorem test50 : Segment (table.targetSlot allowed stop) 50 52 := splitTest50

private theorem test52 : Segment (table.targetSlot allowed stop) 52 54 := splitTest52

private theorem test54 : Segment (table.targetSlot allowed stop) 54 56 := splitTest54

private theorem test56 : Segment (table.targetSlot allowed stop) 56 58 := splitTest56

private theorem test58 : Segment (table.targetSlot allowed stop) 58 60 := splitTest58

private theorem test60 : Segment (table.targetSlot allowed stop) 60 62 := splitTest60

private theorem test62 : Segment (table.targetSlot allowed stop) 62 64 := splitTest62

theorem range48 : Segment (table.targetSlot allowed stop) 48 64 :=
  (combine (combine (combine test48 test50) (combine test52 test54)) (combine (combine test56 test58) (combine test60 test62)))

end Levine.RankFourUnsigned.Chart5648
