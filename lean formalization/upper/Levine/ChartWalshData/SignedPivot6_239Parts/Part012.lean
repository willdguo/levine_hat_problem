import Levine.ChartWalshData.SignedPivot6_239Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 6 239 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns6 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 6 239 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_239
