import Levine.ChartWalshData.SignedPivot3_966Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 966) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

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

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0x20888008822000202, 0x88880000000000004c8c44cc00000000, 0x110000024404000000000202, 0x80800000102000000000404020302000, 0x40000010000020000000800000000, 0xc0000002000000000040c00202000, 0x8000000000000020000000002100000, 0x88000000110001000000440022000200, 0x10000000000220002, 0x1000000000000000200, 0x880000000000010000004400220002, 0x2001000c80048000100110, 0x8840000000000010408004020022110, 0x8004000001200100400c400002000110, 0x80000100000014884008400122110]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 966 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 966 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966
