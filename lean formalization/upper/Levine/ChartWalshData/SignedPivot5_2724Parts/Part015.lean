import Levine.ChartWalshData.SignedPivot5_2724Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_2724

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 2724) :=
  Star.checked_of_descent (Archive.dims5 2724 (by decide) (by decide))
    patterns5 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid5.rotate) layout5.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot5_2724
