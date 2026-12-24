import Levine.ChartWalshData.SignedPivot4_964Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_964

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

end Levine.ChartWalshPrice.SignedPivot4_964


namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000002000000008000000080000a20aaa8aaaaa, 0xcccc000000000000000000000000000000000008000000080000c8ccc8ccc88c, 0x9999000000000000000002000000002000000000000000000000422200006226, 0x50f0000000000000000000000000000000000000000010000000e0f0e0f0a0f0, 0x5a100000000000000000001000000100000000100000000000000000a5a0a5a, 0x142c000000000000000000000000000000000001000000000000283c283c283c, 0x4169000000000000000000010000001000000000000010000000000082908296, 0x2000000000000000000000010000200eb00ab008b00, 0x200000000100000000000240aa41aa01a2, 0xc43300000000000000000200000000000000000100000000020023cc03cc03c4, 0x9166000000000000000000000000002000000000000010000002894681668966, 0x500b0000000000000000000100000000000000000000000002000bf00bf003b0, 0x55a000000000000000000000000001000000008000000080002a15aa15aa11a, 0x1cc3000000000000000000010000000000000008000000080200c33c833cc12c, 0x4986000000000000000000000000001000000000000000000002689669966986]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_964


namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 964 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 964 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_964


namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_964
