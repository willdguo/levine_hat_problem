import Levine.ChartWalshData.SignedPivot4_297Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate3_0_ok : Section.Common.valid 4 297 exterior3 rate3_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior3_ok
    (by kernel_check_true : Section.Common.parallel 4 297 exterior3 rate3_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
