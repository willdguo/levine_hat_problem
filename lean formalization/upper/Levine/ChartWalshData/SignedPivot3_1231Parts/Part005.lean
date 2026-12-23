import Levine.ChartWalshData.SignedPivot3_1231Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1231

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 4) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1231
