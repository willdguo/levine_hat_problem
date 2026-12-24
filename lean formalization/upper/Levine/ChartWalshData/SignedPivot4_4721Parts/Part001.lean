import Levine.ChartWalshData.SignedPivot4_4721Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4721) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721


namespace Levine.ChartWalshPrice.SignedPivot4_4721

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

end Levine.ChartWalshPrice.SignedPivot4_4721


namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8200020082, 0x40000000000000000000000000000000000000000000000000000004000c0, 0x10000000000000000000000000000000000000000000000000000000000042, 0x1000000000000000000000000000000000000000000000000000c0004000c0, 0x4000000000000000000000000000000000000000000000000004200000042, 0x28000000000000000000000000000000000000000000000000000000000000, 0x28000000000000000000000000000000000000000000000000000000020082, 0x200000000000000000000000000000000000000000000000000000008000000, 0x214000000000100000000000000000000000000000000000000000000000000, 0xc000000000, 0x100000000000000000000000000000000000000004208420000, 0x100000000000000000000000000000000000000000008000000, 0x420000, 0x23c000000000100000000000000000000000000000000000000000000000000, 0x228000000000000000000000000000000000000000000000000008208000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721


namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4721 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4721 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721
