import Levine.OldMiddleRankFiveParts.Walsh
import Levine.OldMiddleRankFiveParts.Pivot
import Levine.OldMiddleRankFiveParts.Local
import Levine.OldMiddleRankFiveParts.Costs
import Levine.OldMiddleRankFiveMasks

namespace Levine.OldMiddleRankFive
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 5 := Verified.ofList [walsh, pivot, «local», costs]

theorem index_bits : index.bits = oldMask := by decide +kernel
end Levine.OldMiddleRankFive
