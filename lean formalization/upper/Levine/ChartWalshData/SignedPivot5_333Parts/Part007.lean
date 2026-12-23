import Levine.ChartWalshData.SignedPivot5_333Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_333

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 333 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_333
