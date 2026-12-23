import Levine.ChartWalshData.SignedPivot4_2544Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2544) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544


namespace Levine.ChartWalshPrice.SignedPivot4_2544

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

end Levine.ChartWalshPrice.SignedPivot4_2544


namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000008800008000800a008, 0x800000000000000000000000000400880040c400440c00c, 0x88000000000000000020000000060000000000000006004, 0x900000000000001000000000007000000000500050a000, 0x40000000001000000000, 0x100000000000001000000000001000000404000c102004, 0x8004, 0x10000000000030001000060006000000, 0x4800000000000000000000000000000100000a000200000, 0xc000000000000001000000000001000100402c002000000, 0x80000000000000000000000000000001000002008600000, 0xee00f300000, 0x41000000000000000020000000000088000000001400008, 0x48000000000000000000000000000088004023003304008, 0x1000000000000000020000000020000000089001004000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544


namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2544 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2544 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544
