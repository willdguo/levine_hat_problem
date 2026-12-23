import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page00
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page02
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page04
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page06
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page08
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page10
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page12
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page14
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page16
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page18
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page20
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page22
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page24
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page26
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page28
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page30
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page32
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page34
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page36
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page38
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page40
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page42
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page44
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page46
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page48
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page50
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page52
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page54
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page56
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page58
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page60
import Levine.ChartWalshData.SignedPivot6_39Parts.Part026Image60Page62

namespace Levine.ChartWalshPrice.SignedPivot6_39
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

theorem paidImage60 : Star.Resolved 6 39 (pool.extend plan ⟨60, by decide⟩) guard ⟨60, by decide⟩ := by
  intro N i j _ _ image dim T hp
  exact Pages.covered layout4.rotate patterns6 layout60Page scheme60 plan60Page bank60Page
    guard addr60Page scheme60PageOk layout60PageOk (by decide : 18 = 12+6)
    layout60PageInv (combine (combine (combine (combine (combine paid60Pages0 paid60Pages2) (combine paid60Pages4 paid60Pages6)) (combine (combine paid60Pages8 paid60Pages10) (combine paid60Pages12 paid60Pages14))) (combine (combine (combine paid60Pages16 paid60Pages18) (combine paid60Pages20 paid60Pages22)) (combine (combine paid60Pages24 paid60Pages26) (combine paid60Pages28 paid60Pages30)))) (combine (combine (combine (combine paid60Pages32 paid60Pages34) (combine paid60Pages36 paid60Pages38)) (combine (combine paid60Pages40 paid60Pages42) (combine paid60Pages44 paid60Pages46))) (combine (combine (combine paid60Pages48 paid60Pages50) (combine paid60Pages52 paid60Pages54)) (combine (combine paid60Pages56 paid60Pages58) (combine paid60Pages60 paid60Pages62))))) T (RankSeven.Ambient.covers i j image dim) hp

end Levine.ChartWalshPrice.SignedPivot6_39
