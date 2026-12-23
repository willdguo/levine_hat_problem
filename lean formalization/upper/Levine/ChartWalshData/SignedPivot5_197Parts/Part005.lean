import Levine.ChartWalshData.SignedPivot5_197Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_197

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x8000000000000000000000000800, 0x40000000000000000000000000000000000000000000000000000000000000000008000000000000000004000000800, 0x0, 0x2000000000000000000000004000000000, 0x0, 0x40000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000, 0x0, 0x8000000000000000000000000800, 0x0, 0x40200000000000000000000000000000000000000000000000000000000000000000000000000040000004000000000, 0x200000000000000000000000000000000000000000000000000000000000000008000000000040000000000000800, 0x200000000000000000000000000000000000000000000000000000000002000000010000000000000004000000000, 0x200000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000, 0x40000000000000000000000000000000000000000000000000000000000002000000010000000040000000000000000, 0x10000000040000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_197

namespace Levine.ChartWalshPrice.SignedPivot5_197

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 197 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 197 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_197

namespace Levine.ChartWalshPrice.SignedPivot5_197

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_197
