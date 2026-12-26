import Levine.MiddleRankIndex
import Levine.RankFourLocalData.Complete

namespace Levine.OldMiddleRankFour
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def localPrices : Verified 4 := Verified.ofReceipts RankFourLocal.receipts RankFourLocal.checked_of_selected
end Levine.OldMiddleRankFour
