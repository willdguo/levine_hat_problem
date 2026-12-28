import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part020Redirect04

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem historicalRedirect40 : Star.Redirect 5 455 (pool.extend plan ⟨40, by decide⟩) ⟨40, by decide⟩ :=
  Star.smaller descent0_ok (by kernel_check_true)

theorem historicalRedirect41 : Star.Redirect 5 455 (pool.extend plan ⟨41, by decide⟩) ⟨41, by decide⟩ :=
  Star.smaller descent0_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_455
