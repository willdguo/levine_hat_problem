import Levine.ChartWalshData.SignedPivot4_4859Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4859) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859


namespace Levine.ChartWalshPrice.SignedPivot4_4859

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

end Levine.ChartWalshPrice.SignedPivot4_4859


namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000000000000022aaa2220, 0x400000000000000000000000004000000000040044880000, 0x2000000000000004000000000000000002220, 0x400000000000000000000000000000000000000070b03030, 0x40000000000000000000000000000000000000000000200001210, 0x4000000000000000000000000000000000004000004001c003030, 0x40000000002921210, 0x4000010000000000000000000000000000000400d5002200, 0x2000000000000000000000000000011221100, 0x1000000000000000000000000000000000033003300, 0x2000000000000000000000000000299020100, 0x100000000000000000000400000000004000e200130, 0x400000000000000000000000000000040000000000000801a2110, 0x400004000010000000000000000000000000400000000c0180030, 0x40000000220020110]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859


namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4859 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4859 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859
