import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page00
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page02
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page04
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page06
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page08
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page10
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page12
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page14
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page16
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page18
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page20
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page22
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page24
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page26
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page28
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page30
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page32
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page34
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page36
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page38
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page40
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page42
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page44
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page46
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page48
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page50
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page52
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page54
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page56
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page58
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page60
import Levine.ChartWalshData.SignedPivot6_501Parts.Part030Image62Page62

namespace Levine.ChartWalshPrice.SignedPivot6_501
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paidImage62 : Star.Resolved 6 501 (pool.extend plan ⟨62, by decide⟩) guard ⟨62, by decide⟩ := by
  intro N i j _ _ image dim T hp
  exact Pages.covered layout4.rotate patterns6 layout62Page scheme62 plan62Page bank62Page
    guard addr62Page scheme62PageOk layout62PageOk (by decide : 18 = 12+6)
    layout62PageInv (combine (combine (combine (combine (combine paid62Pages0 paid62Pages2) (combine paid62Pages4 paid62Pages6)) (combine (combine paid62Pages8 paid62Pages10) (combine paid62Pages12 paid62Pages14))) (combine (combine (combine paid62Pages16 paid62Pages18) (combine paid62Pages20 paid62Pages22)) (combine (combine paid62Pages24 paid62Pages26) (combine paid62Pages28 paid62Pages30)))) (combine (combine (combine (combine paid62Pages32 paid62Pages34) (combine paid62Pages36 paid62Pages38)) (combine (combine paid62Pages40 paid62Pages42) (combine paid62Pages44 paid62Pages46))) (combine (combine (combine paid62Pages48 paid62Pages50) (combine paid62Pages52 paid62Pages54)) (combine (combine paid62Pages56 paid62Pages58) (combine paid62Pages60 paid62Pages62))))) T (RankSeven.Ambient.covers i j image dim) hp

end Levine.ChartWalshPrice.SignedPivot6_501
