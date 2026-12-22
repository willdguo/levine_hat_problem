import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page00
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page02
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page04
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page06
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page08
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page10
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page12
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page14
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page16
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page18
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page20
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page22
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page24
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page26
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page28
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page30
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page32
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page34
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page36
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page38
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page40
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page42
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page44
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page46
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page48
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page50
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page52
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page54
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page56
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page58
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page60
import Levine.ChartWalshData.SignedPivot6_22Parts.Part018Image61Page62

namespace Levine.ChartWalshPrice.SignedPivot6_22
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paidImage61 : Star.Resolved 6 22 (pool.extend plan ⟨61, by decide⟩) guard ⟨61, by decide⟩ := by
  intro N i j _ _ image dim T hp
  exact Pages.covered layout4.rotate patterns6 layout61Page scheme61 plan61Page bank61Page
    guard addr61Page scheme61PageOk layout61PageOk (by decide : 18 = 12+6)
    layout61PageInv (combine (combine (combine (combine (combine paid61Pages0 paid61Pages2) (combine paid61Pages4 paid61Pages6)) (combine (combine paid61Pages8 paid61Pages10) (combine paid61Pages12 paid61Pages14))) (combine (combine (combine paid61Pages16 paid61Pages18) (combine paid61Pages20 paid61Pages22)) (combine (combine paid61Pages24 paid61Pages26) (combine paid61Pages28 paid61Pages30)))) (combine (combine (combine (combine paid61Pages32 paid61Pages34) (combine paid61Pages36 paid61Pages38)) (combine (combine paid61Pages40 paid61Pages42) (combine paid61Pages44 paid61Pages46))) (combine (combine (combine paid61Pages48 paid61Pages50) (combine paid61Pages52 paid61Pages54)) (combine (combine paid61Pages56 paid61Pages58) (combine paid61Pages60 paid61Pages62))))) T (RankSeven.Ambient.covers i j image dim) hp

end Levine.ChartWalshPrice.SignedPivot6_22
