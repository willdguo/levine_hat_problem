import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject13
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Reject14
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page005.Price13

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := (((rMask00 ||| (rMask01 ||| rMask02)) ||| ((rMask03 ||| rMask04) ||| (rMask05 ||| rMask06))) ||| (((rMask07 ||| rMask08) ||| (rMask09 ||| rMask10)) ||| ((rMask11 ||| rMask12) ||| (rMask13 ||| rMask14))))
def paidAll : ℕ := (((pMask00 ||| (pMask01 ||| pMask02)) ||| ((pMask03 ||| pMask04) ||| (pMask05 ||| pMask06))) ||| ((pMask07 ||| (pMask08 ||| pMask09)) ||| ((pMask10 ||| pMask11) ||| (pMask12 ||| pMask13))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 5)) (pivots 5) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok01 reject_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 reject_ok04) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok05 reject_ok06))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 reject_ok08) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok09 reject_ok10)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok11 reject_ok12) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok13 reject_ok14)))) (pivots 5) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 5) (pagePrices 5) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok03 price_ok04) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok05 price_ok06))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok07 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok08 price_ok09)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok10 price_ok11) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok12 price_ok13)))) (pagePrices 5) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 5) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 5 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=5)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page005
