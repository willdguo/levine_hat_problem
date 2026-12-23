import Levine.ChartWalshData.SignedPivot3_1310Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0x20000000000000000aaaa, 0x400000000000000000004000000cccc, 0x100000000200000000000000006666, 0x10000000102000000000000000f0f0, 0x4000000000000020000000000005a5a, 0x1020000000000000003c3c, 0x20000040000009696, 0x400000000002000000004000000ff00, 0x100000000200020000000000025588, 0x200000000000000033c4, 0x200020000000000028906, 0x1000000000000000000ff0, 0x4000002a55a, 0x10000000100000000000000000c23c, 0x4000000000000000000000000026996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 1310 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1310 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 1310 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
