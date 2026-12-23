import Levine.ChartWalshData.SignedPivot4_2573Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2573) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573


namespace Levine.ChartWalshPrice.SignedPivot4_2573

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

end Levine.ChartWalshPrice.SignedPivot4_2573


namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000000000200000a00a02020000a00, 0x800000000000000008844804008440804, 0x200000244000000000204, 0x10000000100000008000207020502000, 0x800000000000000020000001000000200, 0x810000000100000000800000008042000, 0x20000000000100000, 0x10010000000100000008800220008000000, 0x0, 0x10000000100000000044024020440200, 0x10000000000000000000844002000000000, 0x10000000000000000000a00025008500a10, 0x200020000a01000002010, 0x8204823000040214, 0x10000000000000200020004001020102814]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573


namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2573 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2573 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573
