import Levine.ChartWalshData.SignedPivot6_210Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot6_210

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 128) && (lane 10 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_210
