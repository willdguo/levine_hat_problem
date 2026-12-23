import Levine.ChartWalshData.SignedPivot4_2567Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2567) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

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

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000002000200008a00a80008008800, 0x8000000000000000008844884008448804, 0x2000200000244000000000000, 0x8000001000100000000000a0500050a000, 0x20000001000000200, 0x1000100000000800000008042004, 0x8000000000000000020000000000108200, 0x10000001000100000008a00aa0028000a00, 0x0, 0x1000100000000244220420440200, 0x10000000000000000008844884408440804, 0x210021008500200, 0x10000000002000200020010a05020402000, 0x10000000000000000000214020400040200, 0x2000200020814200428142004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2567 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2567 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567
