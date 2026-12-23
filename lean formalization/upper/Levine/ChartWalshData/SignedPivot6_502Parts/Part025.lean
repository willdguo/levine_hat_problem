import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page00
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page02
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page04
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page06
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page08
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page10
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page12
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page14
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page16
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page18
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page20
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page22
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page24
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page26
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page28
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page30
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page32
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page34
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page36
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page38
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page40
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page42
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page44
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page46
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page48
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page50
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page52
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page54
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page56
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page58
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page60
import Levine.ChartWalshData.SignedPivot6_502Parts.Part025Image65Page62

namespace Levine.ChartWalshPrice.SignedPivot6_502
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paidImage65 : Star.Resolved 6 502 (pool.extend plan ⟨65, by decide⟩) guard ⟨65, by decide⟩ := by
  intro N i j _ _ image dim T hp
  exact Pages.covered layout4.rotate patterns6 layout65Page scheme65 plan65Page bank65Page
    guard addr65Page scheme65PageOk layout65PageOk (by decide : 18 = 12+6)
    layout65PageInv (combine (combine (combine (combine (combine paid65Pages0 paid65Pages2) (combine paid65Pages4 paid65Pages6)) (combine (combine paid65Pages8 paid65Pages10) (combine paid65Pages12 paid65Pages14))) (combine (combine (combine paid65Pages16 paid65Pages18) (combine paid65Pages20 paid65Pages22)) (combine (combine paid65Pages24 paid65Pages26) (combine paid65Pages28 paid65Pages30)))) (combine (combine (combine (combine paid65Pages32 paid65Pages34) (combine paid65Pages36 paid65Pages38)) (combine (combine paid65Pages40 paid65Pages42) (combine paid65Pages44 paid65Pages46))) (combine (combine (combine paid65Pages48 paid65Pages50) (combine paid65Pages52 paid65Pages54)) (combine (combine paid65Pages56 paid65Pages58) (combine paid65Pages60 paid65Pages62))))) T (RankSeven.Ambient.covers i j image dim) hp

end Levine.ChartWalshPrice.SignedPivot6_502
