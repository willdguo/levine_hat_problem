import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.Inputs
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup05
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup06
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup07
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup08
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup09
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup10
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup11
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup12
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup13
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup14
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup15
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup16
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup17
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup18
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup19
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup20
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup21
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.RejectGroup22
import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.Price00

namespace Levine.ChartWalshPrice.SignedPivot6_8.Image051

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

def rejectAll : ℕ := (((((rMask00 ||| rMask01) ||| (rMask02 ||| (rMask03 ||| rMask04))) ||| ((rMask05 ||| (rMask06 ||| rMask07)) ||| (rMask08 ||| (rMask09 ||| rMask10)))) ||| (((rMask11 ||| (rMask12 ||| rMask13)) ||| (rMask14 ||| (rMask15 ||| rMask16))) ||| ((rMask17 ||| (rMask18 ||| rMask19)) ||| (rMask20 ||| (rMask21 ||| rMask22))))) ||| ((((rMask23 ||| rMask24) ||| (rMask25 ||| (rMask26 ||| rMask27))) ||| ((rMask28 ||| (rMask29 ||| rMask30)) ||| (rMask31 ||| (rMask32 ||| rMask33)))) ||| (((rMask34 ||| (rMask35 ||| rMask36)) ||| (rMask37 ||| (rMask38 ||| rMask39))) ||| ((rMask40 ||| (rMask41 ||| rMask42)) ||| (rMask43 ||| (rMask44 ||| rMask45))))))
def paidAll : ℕ := pMask00

theorem reject_all_ok :
    LocalDoubleCut.SixFrameProposal.Literals.rejectReady 18 frames51 rejectAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.reject_reindex (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok00 reject_ok01) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok02 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok03 reject_ok04))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok05 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok06 reject_ok07)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok08 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok09 reject_ok10)))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok11 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok12 reject_ok13)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok14 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok15 reject_ok16))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok17 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok18 reject_ok19)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok20 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok21 reject_ok22))))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok23 reject_ok24) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok25 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok26 reject_ok27))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok28 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok29 reject_ok30)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok31 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok32 reject_ok33)))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok34 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok35 reject_ok36)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok37 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok38 reject_ok39))) (LocalDoubleCut.SixFrameProposal.Literals.reject_append (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok40 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok41 reject_ok42)) (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok43 (LocalDoubleCut.SixFrameProposal.Literals.reject_append reject_ok44 reject_ok45)))))) frames51 rfl

theorem price_all_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry51 (pool.extend plan 51)
      entry51.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex price_ok00 entry51.indices rfl

end Levine.ChartWalshPrice.SignedPivot6_8.Image051
