import Levine.OldMiddleRankFourParts.Walsh
import Levine.OldMiddleRankFourParts.Pivot
import Levine.OldMiddleRankFourParts.Local
import Levine.OldMiddleRankFourParts.Polar
import Levine.OldMiddleRankFourParts.Costs
import Levine.OldMiddleRankFourParts.Guided
import Levine.OldMiddleRankFourParts.LocalPrices
import Levine.OldMiddleRankFourMasks

namespace Levine.OldMiddleRankFour
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 4 := Verified.ofList [walsh, pivot, «local», polar, costs, guided, parallel, localPrices]

theorem index_bits : index.bits = oldMask := by decide +kernel
end Levine.OldMiddleRankFour
