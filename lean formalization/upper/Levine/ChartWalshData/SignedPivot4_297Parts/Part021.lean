import Levine.ChartWalshData.SignedPivot4_297Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate1_0_ok : Section.Common.valid 4 297 exterior1 rate1_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior1_ok
    (by kernel_check_true : Section.Common.parallel 4 297 exterior1 rate1_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
