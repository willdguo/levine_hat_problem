import Levine.ChartWalshData.SignedPivot3_1231Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1231

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 1231 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1231
