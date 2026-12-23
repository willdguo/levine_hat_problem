import Levine.ChartWalshData.SignedPivot3_778Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 778) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0x280a28200828800220022828a228a, 0x40c0c48040000040440000c0c840c8, 0x1004066424280894066000000006202, 0x40c0e00000a0d00000406040500010, 0x1000042800102500000404200000252, 0x24c24280c10000000000000400, 0x28086004120410000000002120602, 0x10000000200240000000000c300e300, 0x40820140020488000000004182418a, 0x2c001000004110000014401c02288, 0x4200000026990000016681408042, 0x24001400200000160000000c00440, 0x200020100000142000000588400, 0x1000000000000004124412442188110, 0x400201020102014106410640820110]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 778 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 778 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778
