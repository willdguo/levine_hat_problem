import Levine.ChartWalshData.SignedPivot6_110Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 6 110 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_110
