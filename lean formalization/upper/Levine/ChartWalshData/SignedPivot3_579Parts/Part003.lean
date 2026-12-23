import Levine.ChartWalshData.SignedPivot3_579Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0x20002a8aaa82a, 0x400ccc08cc8, 0x10002000000002462, 0x10000010000000f0f0a0f0, 0x100000000000200000852, 0x100000100004003c3c3c30, 0x100010000000080969412, 0x10000400e900ad00, 0x54aa05aa, 0x110000000210011c8, 0x298629962, 0x100000000040009b00d90, 0x10000000020000a452a41a, 0x1000100000000c13c8118, 0x1000000002000268162992]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 579 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 579 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 579 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579
