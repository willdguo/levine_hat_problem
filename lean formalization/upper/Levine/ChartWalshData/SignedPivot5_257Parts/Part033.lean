import Levine.ChartWalshData.SignedPivot5_257Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_257

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 257) :=
  Star.checked_of_descent (Archive.dims5 257 (by decide) (by decide))
    patterns5 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid5.rotate) layout5.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot5_257
