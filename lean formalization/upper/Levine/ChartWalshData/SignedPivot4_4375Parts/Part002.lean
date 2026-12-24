import Levine.ChartWalshData.SignedPivot4_4375Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4375

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4375) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4375


namespace Levine.ChartWalshPrice.SignedPivot4_4375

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

end Levine.ChartWalshPrice.SignedPivot4_4375


namespace Levine.ChartWalshPrice.SignedPivot4_4375

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa82a000000000000000000000000000000000000a28a2a2a2aaa, 0x880c00000000cccc00000000000000000000000000000000000084cc4ccc4c8c, 0x9919000000006466000000000000000000000000000000000000264600006666, 0x907000000000f0f0000000000000000000000000000000000000b0b070f0e0f0, 0x812400000000585a000000000000000000000000000000000000121800004818, 0x183c000000003c3c000000000000000000000000000000000000343c343c2c3c, 0x869000000009416000000000000000000000000000000000000000006168494, 0x9b0000000000b900000000000000000000000000000000000000b7007e006600, 0x8a5400000000052a0000000000000000000000000000000000000000542a452a, 0x124c0000000031cc00000000000000000000000000000000000033cc33cc230c, 0x219000000000000000000000000000000000000000000000000914419620166, 0xa70000000000de000000000000000000000000000000000000007b002f00570, 0xa10a000000000000000000000000000000000000851a245aa118, 0x833c00000000812c000000000000000000000000000000000000833c433cc11c, 0x9269000000000000000000000000000000000000000000000000009661066114]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4375


namespace Levine.ChartWalshPrice.SignedPivot4_4375

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4375 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4375 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4375
