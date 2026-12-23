import Levine.ChartWalshData.SignedPivot4_358Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 358) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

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

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000080000808000002020080, 0x800000000000000000000000000000808000080000808000000400080, 0x0, 0x100000000080, 0x8000000000000000000400000, 0x0, 0x800000000000000000000000000000000000000000000100002020080, 0x4000800000080000c00190002000000, 0x4000000000000000408110000020080, 0x8000000000008110000400000, 0x800000000000000000000000000000800000080000800190000420000, 0x4000000000000000400080000400080, 0x4000008000000000400000000420000, 0x800000000000000000000000000000000000000000000000002000000, 0x80000020000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 358 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 358 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358
