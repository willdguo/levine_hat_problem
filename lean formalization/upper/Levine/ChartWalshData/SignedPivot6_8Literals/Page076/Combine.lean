import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.RejectGroup07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.PriceGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.PriceGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.PriceGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page076.Price09

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page076

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := ((((rMask00 ||| rMask01) ||| (rMask02 ||| (rMask03 ||| rMask04))) ||| ((rMask05 ||| (rMask06 ||| rMask07)) ||| (rMask08 ||| (rMask09 ||| rMask10)))) ||| (((rMask11 ||| (rMask12 ||| rMask13)) ||| (rMask14 ||| (rMask15 ||| rMask16))) ||| ((rMask17 ||| (rMask18 ||| rMask19)) ||| (rMask20 ||| (rMask21 ||| rMask22)))))
def paidAll : ℕ := (((pMask00 ||| pMask01) ||| (pMask02 ||| (pMask03 ||| pMask04))) ||| ((pMask05 ||| pMask06) ||| (pMask07 ||| (pMask08 ||| pMask09))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 76)) (pivots 76) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 reject_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok02 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 reject_ok04))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok05 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok06 reject_ok07)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok08 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok09 reject_ok10)))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok11 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok12 reject_ok13)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok14 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok15 reject_ok16))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok17 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok18 reject_ok19)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok20 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok21 reject_ok22))))) (pivots 76) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 76) (pagePrices 76) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok02 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok05 price_ok06) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok07 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok08 price_ok09)))) (pagePrices 76) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 76) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 76 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=76)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page076
