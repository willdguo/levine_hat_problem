import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.Inputs
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup05
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup06
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup07
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup08
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup09
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup10
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup11
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup12
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup13
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup14
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup15
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup16
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup17
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup18
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup19
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup20
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup21
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup22
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RejectGroup23
import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.Price00

namespace Levine.ChartWalshPrice.SignedPivot6_8.Image052

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
open private force from Levine.ChartWalshSparse
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 1048576

def rejectAll : ℕ := (((((rMask00 ||| (rMask01 ||| rMask02)) ||| (rMask03 ||| (rMask04 ||| rMask05))) ||| ((rMask06 ||| (rMask07 ||| rMask08)) ||| (rMask09 ||| (rMask10 ||| rMask11)))) ||| (((rMask12 ||| (rMask13 ||| rMask14)) ||| (rMask15 ||| (rMask16 ||| rMask17))) ||| ((rMask18 ||| (rMask19 ||| rMask20)) ||| (rMask21 ||| (rMask22 ||| rMask23))))) ||| ((((rMask24 ||| (rMask25 ||| rMask26)) ||| (rMask27 ||| (rMask28 ||| rMask29))) ||| ((rMask30 ||| (rMask31 ||| rMask32)) ||| (rMask33 ||| (rMask34 ||| rMask35)))) ||| (((rMask36 ||| (rMask37 ||| rMask38)) ||| (rMask39 ||| (rMask40 ||| rMask41))) ||| ((rMask42 ||| (rMask43 ||| rMask44)) ||| (rMask45 ||| (rMask46 ||| rMask47))))))
def paidAll : ℕ := pMask00

theorem reject_all_ok :
    LocalDoubleCut.SixFrameProposal.Literals.rejectReady 18 frames52 rejectAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.reject_reindex (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok00 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok01 reject_ok02)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok03 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok04 reject_ok05))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok06 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok07 reject_ok08)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok09 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok10 reject_ok11)))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok12 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok13 reject_ok14)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok15 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok16 reject_ok17))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok18 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok19 reject_ok20)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok21 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok22 reject_ok23))))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok24 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok25 reject_ok26)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok27 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok28 reject_ok29))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok30 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok31 reject_ok32)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok33 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok34 reject_ok35)))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok36 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok37 reject_ok38)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok39 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok40 reject_ok41))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok42 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok43 reject_ok44)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok45 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok46 reject_ok47)))))) frames52 rfl

theorem price_all_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry52 (pool.extend plan 52)
      entry52.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex price_ok00 entry52.indices rfl

end Levine.ChartWalshPrice.SignedPivot6_8.Image052
