import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page00
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page01
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page02
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page03
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page04
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page05
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page06
import Levine.ChartWalshData.SignedPivot5_2026Parts.Part019Image65Page07

namespace Levine.ChartWalshPrice.SignedPivot5_2026
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paidImage65 : Star.Resolved 5 2026 (pool.extend plan ⟨65, by decide⟩) guard ⟨65, by decide⟩ := by
  intro N i j _ _ image dim T hp
  exact Pages.covered layout4.rotate patterns5 layout65Page scheme65 plan65Page bank65Page
    guard addr65Page scheme65PageOk layout65PageOk (by decide : 15 = 12+3)
    layout65PageInv (combine (combine (combine paid65Pages0 paid65Pages1) (combine paid65Pages2 paid65Pages3)) (combine (combine paid65Pages4 paid65Pages5) (combine paid65Pages6 paid65Pages7))) T (RankSeven.Ambient.covers i j image dim) hp

end Levine.ChartWalshPrice.SignedPivot5_2026
