import Levine.ChartWalshData.SignedPivot4_315Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 315) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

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

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000200080020000000, 0x8040000000000000000, 0x0, 0x0, 0x0, 0x8040000080020040000, 0x2000000000000000200000000040000, 0x2000000000000000200080020000000, 0x0, 0x0, 0x8040000000000000000, 0x0, 0x0, 0x2000000000000000200000000040000, 0x8040000080020040000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 315 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 315 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_315
