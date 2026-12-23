import Levine.ChartWalshData.SignedPivot6_205Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot6_205

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 6 205 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot6_205
