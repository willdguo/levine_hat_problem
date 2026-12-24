import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.RejectGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.RejectGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.RejectGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.RejectGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.RejectGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.PriceGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page064.Price03

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page064

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := (((rMask00 ||| (rMask01 ||| rMask02)) ||| ((rMask03 ||| rMask04) ||| (rMask05 ||| rMask06))) ||| ((rMask07 ||| (rMask08 ||| rMask09)) ||| ((rMask10 ||| rMask11) ||| (rMask12 ||| rMask13))))
def paidAll : ℕ := ((pMask00 ||| pMask01) ||| (pMask02 ||| pMask03))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 64)) (pivots 64) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok01 reject_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 reject_ok04) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok05 reject_ok06))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok08 reject_ok09)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok10 reject_ok11) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok12 reject_ok13)))) (pivots 64) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 64) (pagePrices 64) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok02 price_ok03)) (pagePrices 64) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 64) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 64 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=64)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page064
