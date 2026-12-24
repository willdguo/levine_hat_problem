import Levine.ChartWalshData.SignedPivot4_2970Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2970) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970


namespace Levine.ChartWalshPrice.SignedPivot4_2970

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

end Levine.ChartWalshPrice.SignedPivot4_2970


namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000000000000080a00000a0200a0aa0a0, 0x800000400000000000084800000008448488084, 0x2000000000000000004040000002400002004, 0x80a00000a080405000a0, 0x0, 0x2000000000000000000000800000400000000000000040000000000100004, 0x2000000000000000080800000000002028004, 0x80000000000000000008100000020004a00a100, 0x20000000000000000000000000020000200a0, 0x2000000000000000000000000000400000000000000000000208402402084, 0x81240000802408428104, 0x80000000000000000000580000000a0025000a0, 0x20000000000000000000000020000000000000000850000002000004a8100, 0x400000000000081240000802042188104, 0x1800000200000020084]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970


namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2970 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2970 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970
