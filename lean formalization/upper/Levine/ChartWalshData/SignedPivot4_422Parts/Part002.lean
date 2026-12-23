import Levine.ChartWalshData.SignedPivot4_422Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 422) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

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

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8202aa82a0000000000020aa22a2a0a2822a80aaa, 0x8044888480000000004000884484c484c40cc08cc, 0x246200000000000002260000426400004266, 0x2060a07000000000000000b07060000060e040e0, 0x1004a085a000000000002180200000000480a484a, 0x12428283800000000040018340000000008240824, 0x841200000000000000001206000002860086, 0x25002d000000000004001a007b004b0062000900, 0x80128010a0000000000000000412a4128402841a8, 0x821482148000000000000028402480248000c008c, 0x162014000000000000218261864086000600824, 0x5600d400000000004000ab00b600b6008200b20, 0x100000000000000000000000221480140204a0108, 0x1000000000000000000000234422c4324422c4224, 0x2102210200000000000208864802490448064804]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 422 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 422 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422
