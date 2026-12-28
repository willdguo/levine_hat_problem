import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part020Redirect01

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem historicalRedirect14 : Star.Redirect 5 455 (pool.extend plan ⟨14, by decide⟩) ⟨14, by decide⟩ :=
  Star.smaller descent0_ok (by kernel_check_true)

theorem historicalRedirect15 : Star.Redirect 5 455 (pool.extend plan ⟨15, by decide⟩) ⟨15, by decide⟩ :=
  Star.smaller descent0_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_455
