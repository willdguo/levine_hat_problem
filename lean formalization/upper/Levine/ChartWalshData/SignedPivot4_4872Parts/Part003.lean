import Levine.ChartWalshData.SignedPivot4_4872Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4872) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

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

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xaa0000000000000000000002000000000000000000000000020002aa0a2800, 0x40c8000000000000000000000000000000000000004000000000040088480840, 0x4062000000000000000000000200000000000000004000000002000000002264, 0x50e00000000000000000000000000000000000000000004010000000a0503060, 0x1000000000000000000400000000200001a40, 0x1428000000000000000000000000000000000000000000001000040028142814, 0x1482000000000000000000000001000000000000000000000000000082060214, 0x2000000000000000000000010000400a8002a00, 0x41000000000000000000000000000000000000000000000000000000020000, 0x4023000000000000000000000200000000000000000000001000000023403044, 0x4089000000000000000000000000000000000000000000000000000289421060, 0x500b00000000000000000000000100000000000000400040000004000b400a60, 0x40004000020000215a2040, 0x14c30000000000000000000000010000000000000000000000000000000c0214, 0x1469000000000000000000000000000000000000000000000002000228162814]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4872 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4872 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872
