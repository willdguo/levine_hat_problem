import Levine.ChartWalshData.SignedPivot6_245Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 245) :=
  Star.checked_of_descent (Archive.dims6 245 (by decide) (by decide))
    patterns6 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=rotation6) rotation6_ok bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot6_245
