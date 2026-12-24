import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject13
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject14
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject15
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject16
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject17
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject18
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject19
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject20
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject21
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject22
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject23
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject24
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Reject25
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price13
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price14
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price15
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price16
import Levine.ChartWalshData.SignedPivot6_8Literals.Page007.Price17

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := ((((rMask00 ||| (rMask01 ||| rMask02)) ||| (rMask03 ||| (rMask04 ||| rMask05))) ||| ((rMask06 ||| (rMask07 ||| rMask08)) ||| ((rMask09 ||| rMask10) ||| (rMask11 ||| rMask12)))) ||| (((rMask13 ||| (rMask14 ||| rMask15)) ||| (rMask16 ||| (rMask17 ||| rMask18))) ||| ((rMask19 ||| (rMask20 ||| rMask21)) ||| ((rMask22 ||| rMask23) ||| (rMask24 ||| rMask25)))))
def paidAll : ℕ := ((((pMask00 ||| pMask01) ||| (pMask02 ||| pMask03)) ||| ((pMask04 ||| pMask05) ||| (pMask06 ||| (pMask07 ||| pMask08)))) ||| (((pMask09 ||| pMask10) ||| (pMask11 ||| pMask12)) ||| ((pMask13 ||| pMask14) ||| (pMask15 ||| (pMask16 ||| pMask17)))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 7)) (pivots 7) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok01 reject_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok04 reject_ok05))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok06 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 reject_ok08)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok09 reject_ok10) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok11 reject_ok12)))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok13 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok14 reject_ok15)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok16 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok17 reject_ok18))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok19 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok20 reject_ok21)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok22 reject_ok23) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok24 reject_ok25))))) (pivots 7) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 7) (pagePrices 7) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok02 price_ok03)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok04 price_ok05) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok06 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok07 price_ok08)))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok09 price_ok10) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok11 price_ok12)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok13 price_ok14) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok15 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok16 price_ok17))))) (pagePrices 7) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 7) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 7 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=7)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page007
