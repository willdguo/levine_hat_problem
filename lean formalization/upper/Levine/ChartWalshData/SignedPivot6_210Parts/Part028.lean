import Levine.ChartWalshData.SignedPivot6_210Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot6_210

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 6 210 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns6 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_210
