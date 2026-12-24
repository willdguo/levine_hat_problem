import Levine.ChartWalshData.SignedPivot4_287Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 287) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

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

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa000000000000000000000002000000002000000000080000020800002, 0x80000000000000000000000040000000000000000000c0000000c00000, 0x4000000002000000000000000000000002, 0x7000000000000000000040000020400000, 0xa000000000000000000000005000000001000000000000000000000002, 0x8000000000000000000000000000000000000000000000000020000000, 0x1000000000000000000000002, 0x0, 0x1000000000000000000000000000000001000000000080000000800000, 0x3000000000000000000000000000000000000000000080000020800000, 0x2000000001000000000040000000400000, 0x0, 0x1000000000000000000000000000000002000000000040000020400000, 0x3000000000000000000000003000000000000000000000000000000000, 0x1000000002000000000000000020000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 287 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 287 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287
