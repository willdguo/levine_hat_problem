import Levine.ChartWalshData.SignedPivot4_3035Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3035) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035


namespace Levine.ChartWalshPrice.SignedPivot4_3035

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

end Levine.ChartWalshPrice.SignedPivot4_3035


namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000080000000822aa000088a08a0a80a2, 0x4000000000000000000080000000844cc00008484cc4cc4c4, 0x4000000000000000000000000000000000000042600000066, 0x100000000000000000000000000000000000100060e000001090c0708030, 0x1000000000000000000000000000000100000000024a0000181200004002, 0x20000000000040000000000000000000100000000202c000000000c340434, 0x4000000000000000000000000100006860000000082120004, 0x1000000001000000000000000000000000001000670000009d00ce00d500, 0x10000000010000000000000000000001000000000000000015a0402a1082, 0x20000000000000000000000000000000100000000000000001184024811c0, 0x100001660000912688669142, 0x100000000000000000000000000000003e000000c8006700510, 0x2000000000100000000000000000000080000000825420000040200528102, 0x80000000843240000011042300110, 0x21860000011048164002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035


namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3035 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3035 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035
