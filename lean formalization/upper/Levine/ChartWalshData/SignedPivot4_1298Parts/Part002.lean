import Levine.ChartWalshData.SignedPivot4_1298Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000000020200000, 0x404000000000, 0x0, 0x20000000000000000000000000404020200000, 0x0, 0x0, 0x0, 0x400020000000, 0x2000000220100, 0x0, 0x20000000000000000000000002004000020100, 0x1000200000, 0x2005020020100, 0x20000000000000000000000000401000000000, 0x2001000020100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1298 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1298 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1298 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298
