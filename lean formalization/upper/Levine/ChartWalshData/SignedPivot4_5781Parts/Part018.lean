import Levine.ChartWalshData.SignedPivot4_5781Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_5781

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage45 : Star.test grid4.rotate plan pool guard hints bank ⟨45, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage47 : Star.test grid4.rotate plan pool guard hints bank ⟨47, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage49 : Star.test grid4.rotate plan pool guard hints bank ⟨49, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5781
