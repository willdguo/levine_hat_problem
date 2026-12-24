import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject10
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject11
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject12
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject13
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject14
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject15
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject16
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject17
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject18
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject19
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Reject20
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price09
import Levine.ChartWalshData.SignedPivot6_8Literals.Page003.Price10

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page003

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := ((((rMask00 ||| rMask01) ||| (rMask02 ||| (rMask03 ||| rMask04))) ||| ((rMask05 ||| rMask06) ||| (rMask07 ||| (rMask08 ||| rMask09)))) ||| (((rMask10 ||| rMask11) ||| (rMask12 ||| (rMask13 ||| rMask14))) ||| ((rMask15 ||| (rMask16 ||| rMask17)) ||| (rMask18 ||| (rMask19 ||| rMask20)))))
def paidAll : ℕ := (((pMask00 ||| pMask01) ||| (pMask02 ||| (pMask03 ||| pMask04))) ||| ((pMask05 ||| (pMask06 ||| pMask07)) ||| (pMask08 ||| (pMask09 ||| pMask10))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 3)) (pivots 3) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 reject_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok02 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 reject_ok04))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok05 reject_ok06) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok08 reject_ok09)))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok10 reject_ok11) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok12 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok13 reject_ok14))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok15 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok16 reject_ok17)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok18 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok19 reject_ok20))))) (pivots 3) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 3) (pagePrices 3) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok02 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok05 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok06 price_ok07)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok08 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok09 price_ok10)))) (pagePrices 3) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 3) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 3 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=3)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page003
