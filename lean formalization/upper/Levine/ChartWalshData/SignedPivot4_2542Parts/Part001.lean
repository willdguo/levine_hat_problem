import Levine.ChartWalshData.SignedPivot4_2542Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2542) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2542


namespace Levine.ChartWalshPrice.SignedPivot4_2542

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

end Levine.ChartWalshPrice.SignedPivot4_2542


namespace Levine.ChartWalshPrice.SignedPivot4_2542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000082a28a8a82a28a8a8282, 0xc4c4c8c8c0c4c8c8c0c4, 0x20000000044664242000000004246, 0x100000000000d0d0d0d060e0c0c090d0, 0x10000000052520000424200001252, 0x10000000000014001010200400000014, 0x10000000094820000000082028296, 0x1000000000008300cb00c300c300d300, 0x1000000000000518241a241825182, 0x100000000000018003c003c403c003c4, 0x10000000000009942816281428146, 0x3f00bd003e00bd00380, 0x20000000081528158a142815a8102, 0xc124c318c324c3188304, 0x20000000041864990618249920184]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2542


namespace Levine.ChartWalshPrice.SignedPivot4_2542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2542 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2542 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2542
