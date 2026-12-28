import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part019

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem historicalRedirect4 : Star.Redirect 5 455 (pool.extend plan ⟨4, by decide⟩) ⟨4, by decide⟩ :=
  Star.smaller descent0_ok (by kernel_check_true)

theorem historicalRedirect5 : Star.Redirect 5 455 (pool.extend plan ⟨5, by decide⟩) ⟨5, by decide⟩ :=
  Star.smaller descent0_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_455
