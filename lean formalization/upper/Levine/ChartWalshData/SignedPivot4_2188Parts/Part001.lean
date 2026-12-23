import Levine.ChartWalshData.SignedPivot4_2188Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2188) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188


namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188


namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000002028000000000, 0x4000000000000000000000000000000000000000000000000008000404000, 0x1000000000000000000000000000000000000000000020000002000000004000, 0x1000000000000000000000000000000000000000000000000000000000400000, 0x4000000000000000000000000000000000000000000000000020000000000, 0x0, 0x0, 0x1000000000000000000000000000000000000000000020000000020000004000, 0x4000000000000000000000000000000000000000000000000000000004000, 0x20000000000000400000, 0x0, 0x28001400000, 0x2000001000000, 0x4000000000000000000000000000000000000000000000000000001000000, 0x1000000000000000000000000000000000000000000000000002008001000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188


namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2188 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2188 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188
