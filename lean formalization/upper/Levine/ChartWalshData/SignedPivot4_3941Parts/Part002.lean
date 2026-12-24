import Levine.ChartWalshData.SignedPivot4_3941Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3941) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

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

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8282000000000000000000002a28a828, 0x4000040008000000000c480000000000000000000004848c840, 0x1000002000000000046020000000000000000000000006060, 0x4000800000000000000000000000000000000060506070, 0x2000000000085800000000000000000000000004258, 0x10000000000000000c38200000000000000000000283c2828, 0x400000000000000000000000000000000000000000002040200, 0x40000000200000000000000000000000000100004002900a900, 0x1000000800000000002100000000000001000040041280128, 0x44120000000000001000000422482148, 0x4000000000000046900000000000001000000409608960, 0x100000000000000000790000000000100001004000b700b70, 0x40000400000000000000412000000000100001004002148a158, 0x20000000000021000000000010000100004013c8328, 0x800000000041920000000001000010000468042800]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3941 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3941 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941
