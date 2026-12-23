import Levine.ChartWalshData.SignedPivot3_1470Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 1470) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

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

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xa2aaaaaaaaaa0002a288a82822a2, 0x488cc4ccc8cc888c0000c4ccc8cc44c0, 0x19996666626600000002000000006262, 0x50f0f0f00000a0f01000f0f0c0f070f0, 0x5a5525a00000a5a0001521a00005a52, 0x1c3c343c00002c2c1000342c281c3c30, 0x8699696000084800001948600001282, 0x57000000fa002d001000f700eb007700, 0x255000050aa05a80001000041aa1182, 0x12cc000032cc22c4100033cc02cc3380, 0x6990000986688660001000088461122, 0x7f00bf00f10, 0x12a50000000000000002a51a815a2112, 0x433c00000000833c0000432cc21c4330, 0x29960002618668966912]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 1470 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1470 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470
