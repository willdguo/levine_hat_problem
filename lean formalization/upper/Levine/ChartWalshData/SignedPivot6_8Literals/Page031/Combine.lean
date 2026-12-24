import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.RejectGroup06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.PriceGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.PriceGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.PriceGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.PriceGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page031.PriceGroup04

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := ((((rMask00 ||| rMask01) ||| (rMask02 ||| (rMask03 ||| rMask04))) ||| ((rMask05 ||| rMask06) ||| (rMask07 ||| (rMask08 ||| rMask09)))) ||| (((rMask10 ||| rMask11) ||| (rMask12 ||| (rMask13 ||| rMask14))) ||| ((rMask15 ||| (rMask16 ||| rMask17)) ||| (rMask18 ||| (rMask19 ||| rMask20)))))
def paidAll : ℕ := (((pMask00 ||| (pMask01 ||| pMask02)) ||| ((pMask03 ||| pMask04) ||| (pMask05 ||| pMask06))) ||| (((pMask07 ||| pMask08) ||| (pMask09 ||| pMask10)) ||| ((pMask11 ||| pMask12) ||| (pMask13 ||| pMask14))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 31)) (pivots 31) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 reject_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok02 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 reject_ok04))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok05 reject_ok06) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok08 reject_ok09)))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok10 reject_ok11) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok12 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok13 reject_ok14))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok15 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok16 reject_ok17)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok18 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok19 reject_ok20))))) (pivots 31) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 31) (pagePrices 31) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok03 price_ok04) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok05 price_ok06))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok07 price_ok08) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok09 price_ok10)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok11 price_ok12) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok13 price_ok14)))) (pagePrices 31) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 31) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 31 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=31)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page031
