import Levine.ChartWalshData.SignedPivot5_2182Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_2182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2182 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2182 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2182
