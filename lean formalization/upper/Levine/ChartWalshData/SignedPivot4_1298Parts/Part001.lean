import Levine.ChartWalshData.SignedPivot4_1298Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1298) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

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

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x200000800000000000000000000000000000008800000, 0x400000000000000000000000000000004000000000000000008800000, 0x800000000000004000000000000040000004000, 0x0, 0x8004000, 0x400000000000200000000000000000000000000000000040008000000, 0x0, 0x40000004000, 0x400000000000000000000000000000000000000000000000000800000, 0x4000800000, 0x200000000000000000000000000000000004000000000, 0x200000000000000000000000000000000004000000000, 0x400000000000000000800000000000000000000000000044000000000, 0x4000000000000000000004000, 0x800000000000004000000000000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1298 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1298 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298
