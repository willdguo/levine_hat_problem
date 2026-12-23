import Levine.ChartWalshData.SignedPivot4_1586Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000020000000000200200882200, 0x80004000000000000004c80040, 0x20000100000000000000000000000100000000000200000044, 0x20000000000000000000000080004000000000302010402050, 0x100000000000010000240, 0x20000000000000000000000000000000000000102000000010, 0x100000000000000000000020000000000000004000004, 0x20000000000220051002200, 0x80000000000002102a55280000, 0x1000000000000000000000001000000000208004c0004, 0x4000000002102200240000, 0x100000000021005e00210, 0x4000000002201801002010, 0x100000000000000000000020000000000021840240014, 0x80000000000002001040840010]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1586 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1586 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1586 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586
