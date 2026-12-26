import Levine.ChartWalshData.SignedPivot4_1Parts.Part070

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1) :=
  Star.checked_of_alternatives (Archive.dims4 1 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1
