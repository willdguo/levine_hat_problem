import Levine.ChartWalshData.SignedPivot3_1248Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 3 1248 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1248
