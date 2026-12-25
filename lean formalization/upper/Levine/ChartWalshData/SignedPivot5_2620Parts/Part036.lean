import Levine.ChartWalshData.SignedPivot5_2620Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot5_2620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 5 2620 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2620
