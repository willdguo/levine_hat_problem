import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject13
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject14
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject15
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject16
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject17
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject18
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject19
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject20
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject21
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject22
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject23
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Reject24
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price13
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price14
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price15
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price16
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price17
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price18
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price19
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price20
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price21
import Levine.ChartWalshData.SignedPivot6_8Literals.Page006.Price22

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := ((((rMask00 ||| (rMask01 ||| rMask02)) ||| (rMask03 ||| (rMask04 ||| rMask05))) ||| ((rMask06 ||| (rMask07 ||| rMask08)) ||| (rMask09 ||| (rMask10 ||| rMask11)))) ||| (((rMask12 ||| (rMask13 ||| rMask14)) ||| (rMask15 ||| (rMask16 ||| rMask17))) ||| ((rMask18 ||| (rMask19 ||| rMask20)) ||| ((rMask21 ||| rMask22) ||| (rMask23 ||| rMask24)))))
def paidAll : ℕ := ((((pMask00 ||| pMask01) ||| (pMask02 ||| (pMask03 ||| pMask04))) ||| ((pMask05 ||| (pMask06 ||| pMask07)) ||| (pMask08 ||| (pMask09 ||| pMask10)))) ||| (((pMask11 ||| (pMask12 ||| pMask13)) ||| (pMask14 ||| (pMask15 ||| pMask16))) ||| ((pMask17 ||| (pMask18 ||| pMask19)) ||| (pMask20 ||| (pMask21 ||| pMask22)))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 6)) (pivots 6) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok01 reject_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok04 reject_ok05))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok06 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 reject_ok08)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok09 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok10 reject_ok11)))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok12 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok13 reject_ok14)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok15 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok16 reject_ok17))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok18 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok19 reject_ok20)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok21 reject_ok22) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok23 reject_ok24))))) (pivots 6) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 6) (pagePrices 6) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok02 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok05 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok06 price_ok07)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok08 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok09 price_ok10)))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok11 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok12 price_ok13)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok14 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok15 price_ok16))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok17 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok18 price_ok19)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok20 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok21 price_ok22))))) (pagePrices 6) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 6) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 6 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=6)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page006
