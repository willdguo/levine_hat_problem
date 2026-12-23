import Levine.ChartWalshData.SignedPivot5_1229Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x200000000000000000000000000000020000020080, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000400000000080, 0x200000000000000000000000000000020000000000, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000400000000080, 0x18000000000000000000000000, 0x0, 0x20080, 0x420000000000, 0x20080, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000020000000080, 0x0, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000010000000000000000000000080, 0x18000000000000000000000000, 0x200000000000000000000000000000400000000000, 0x20080]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1229

namespace Levine.ChartWalshPrice.SignedPivot5_1229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 1229 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 1229 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1229

namespace Levine.ChartWalshPrice.SignedPivot5_1229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1229
