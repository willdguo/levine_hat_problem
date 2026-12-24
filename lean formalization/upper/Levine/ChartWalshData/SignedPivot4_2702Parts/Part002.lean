import Levine.ChartWalshData.SignedPivot4_2702Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2702) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702


namespace Levine.ChartWalshPrice.SignedPivot4_2702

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

end Levine.ChartWalshPrice.SignedPivot4_2702


namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x280020000080000, 0x8000000000000000000000000000000000000004000000000080008000084000, 0x9000000000000000000000000000000000000004000000000200000000006000, 0x9000000000000000000000000000000000001000000000000010008000004000, 0x8000000000000000000000000000000000001000000000000000020000004000, 0x10000000002000, 0x0, 0x1000000000000200060040002000, 0x1000000000000000040040080000, 0x1000000000000000000000000000000000000000000000000200008000080000, 0x0, 0x80068000000000, 0x1000000000000000000000000000000000000000000000000010040000002000, 0x4000000000000000040000000, 0x4000000000090000040000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702


namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2702 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2702 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702
