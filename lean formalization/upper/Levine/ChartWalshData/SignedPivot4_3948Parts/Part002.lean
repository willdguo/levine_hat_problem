import Levine.ChartWalshData.SignedPivot4_3948Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3948) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948


namespace Levine.ChartWalshPrice.SignedPivot4_3948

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

end Levine.ChartWalshPrice.SignedPivot4_3948


namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x82800000000000000000000000280828, 0x800000000000000000000000000004800000000000000000000008400840, 0x6020000000000000000000000000040, 0x800000000000000000000000000000000000000000000000000000402040, 0x800000000000000000000000000040, 0x82020000000000000000000008282028, 0x0, 0x800000000000000000000000000000000000000000000000040068002900, 0x82100000000000000000040040280128, 0x4120000000000000000000420402100, 0x6800000000000000000000408000900, 0x4900000000000000010040008400000, 0x4000000000000000010040020000000, 0x800000000000000000000000000082000000000000000010000440280028, 0x920000000000000010000468000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948


namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3948 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3948 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948
