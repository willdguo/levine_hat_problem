import Levine.ChartWalshData.SignedPivot4_3319Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000000000a8aaa8888aaa, 0x4000040000000000000000000000000040000004000000000ccc4cccccccc, 0x1000000000010002000000000000000000040000004000000000642600006666, 0x10000000400000000000000000000000000010000000004000007070e0d06070, 0x4000000010002000000000000000000001000000000400000581800004258, 0x1000110000004000000000014043c, 0x2000000000000000000010001100000040000000084900404, 0x10000000400001000000000000000000000010001000000000009700ff00af00, 0x400000001000000000000000000000000100010000000000015aa518a058a, 0x10000000000000000000001000100000000000033cc33c82388, 0x10001000000000000996699068942, 0x1000000000000000000000000000040004000000f7002500210, 0x4000400000a55a241aa052, 0x4000040000100000000000000000000040000000000040000821c42188010, 0x1000000000010000000000000000000000040000000000040000281660062002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3319 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3319 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3319 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319
