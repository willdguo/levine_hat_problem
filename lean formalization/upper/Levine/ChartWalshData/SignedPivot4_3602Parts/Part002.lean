import Levine.ChartWalshData.SignedPivot4_3602Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3602) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602


namespace Levine.ChartWalshPrice.SignedPivot4_3602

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

end Levine.ChartWalshPrice.SignedPivot4_3602


namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x280000000000000000000000000000082000000000008008882, 0xc000000000000004000000000000008004000000000c008480, 0x240000000000000000000000000000000000000000000000402, 0x10c0000000000000000000000000000080000000000000008080, 0x1240000000000000000000000000000002000000000000000802, 0x4000000000000000004000000000c000000, 0x280000000000000000000000000000080000000000000008082, 0x1100000000000000040000000000000003000000000008000c00, 0x1100000000000000000000000000000000000000000004000400, 0x0, 0x1040000000008000000, 0x80000000000000040000000000000003000010000000000800, 0x10000004000000, 0x100000000000000000000000000000000000010000000000000, 0x180000000000000000000000000000001040010000008000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602


namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3602 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3602 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602
