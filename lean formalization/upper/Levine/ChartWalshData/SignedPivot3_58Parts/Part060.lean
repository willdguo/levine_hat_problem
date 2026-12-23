import Levine.ChartWalshData.SignedPivot3_58Parts.Part059

namespace Levine.ChartWalshPrice.SignedPivot3_58

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem checked : PhysicalChartRanks.Checked (Archive.basis 3 58) :=
  Star.checked_of_descent (Archive.dims3 58 (by decide) (by decide))
    patterns3 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=rotation3) rotation3_ok bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot3_58
