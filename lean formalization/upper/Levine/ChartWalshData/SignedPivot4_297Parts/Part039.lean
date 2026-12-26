import Levine.ChartWalshData.SignedPivot4_297Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates3_ok : rates3.all (Section.Common.valid 4 297 exterior3) = true := by
  unfold rates3
  refine Pivot.valid_cons rate3_0_ok ?_
  refine Pivot.valid_cons rate3_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
