import Levine.ChartWalshData.SignedPivot3_966Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0x200000000aaaaaaaa, 0x4ccc000000000000cccccccc, 0x199900020000000000006666, 0x70f0000000000000f0f0f0f0, 0x25250002000000000000185a, 0x3c3c0000000000003c3c3c3c, 0x20000000086969416, 0x7f00010000000000ff00f700, 0x2a55000100000000042a55aa, 0x238801000000000033cc33cc, 0x468900010000000080269166, 0xfb00100000000000ff00ff0, 0x5a85000100000000a40aa15a, 0x433c010000000000c33cc334, 0x166900010000000028162916]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 966 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 966 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 966 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966
