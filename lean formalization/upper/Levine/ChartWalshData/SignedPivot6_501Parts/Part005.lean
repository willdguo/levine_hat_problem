import Levine.ChartWalshData.SignedPivot6_501Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot6_501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 6 501 6 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_501
