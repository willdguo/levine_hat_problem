import Levine.ChartWalshData.SignedPivot4_2467Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2467) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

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

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000088282828208280a28, 0x88080848448084848, 0x2000000000000000000000000000202000000004240, 0x2000000000000000001000001040202060, 0x20000000000000000000000021200000a48, 0x2000000000000000001000040408002808, 0x20000000000000000000000000000000200, 0x2000000020000000000000000009300860049000000, 0x2000000000000000001182008241280020, 0x2000000020000000000000000001380028401480140, 0x2000000000000000009102800609600140, 0x280061009600160, 0x88002001201482140, 0x88200020440284000, 0x82000640006000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2467 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2467 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467
