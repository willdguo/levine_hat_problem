import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.Loops
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.RejectGroup08
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup00
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup01
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup02
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup03
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup04
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup05
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup06
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup07
import Levine.ChartWalshData.SignedPivot6_8Literals.Page025.PriceGroup08

namespace Levine.ChartWalshPrice.SignedPivot6_8.Page025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rejectAll : ℕ := ((((rMask00 ||| (rMask01 ||| rMask02)) ||| (rMask03 ||| (rMask04 ||| rMask05))) ||| ((rMask06 ||| (rMask07 ||| rMask08)) ||| ((rMask09 ||| rMask10) ||| (rMask11 ||| rMask12)))) ||| (((rMask13 ||| (rMask14 ||| rMask15)) ||| (rMask16 ||| (rMask17 ||| rMask18))) ||| ((rMask19 ||| (rMask20 ||| rMask21)) ||| ((rMask22 ||| rMask23) ||| (rMask24 ||| rMask25)))))
def paidAll : ℕ := ((((pMask00 ||| (pMask01 ||| pMask02)) ||| (pMask03 ||| (pMask04 ||| pMask05))) ||| ((pMask06 ||| (pMask07 ||| pMask08)) ||| ((pMask09 ||| pMask10) ||| (pMask11 ||| pMask12)))) ||| (((pMask13 ||| (pMask14 ||| pMask15)) ||| (pMask16 ||| (pMask17 ||| pMask18))) ||| ((pMask19 ||| (pMask20 ||| pMask21)) ||| ((pMask22 ||| pMask23) ||| (pMask24 ||| pMask25)))))

theorem reject_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.rejectReady 16 (LocalDoubleCut.Six.Page.planes columns layout (fromNat 8 25)) (pivots 25) rejectAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.reject_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok01 reject_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok03 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok04 reject_ok05))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok06 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok07 reject_ok08)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok09 reject_ok10) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok11 reject_ok12)))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok13 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok14 reject_ok15)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok16 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok17 reject_ok18))) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok19 (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok20 reject_ok21)) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok22 reject_ok23) (LocalDoubleCut.Six.Page.Permuted.Literals.reject_append reject_ok24 reject_ok25))))) (pivots 25) rfl

theorem price_all_ok :
    LocalDoubleCut.Six.Page.Permuted.Literals.priceReady grid4.rotate layout scheme lastPlan
      (fromNat 8 25) (pagePrices 25) paidAll = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.price_reindex (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok00 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok03 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok04 price_ok05))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok06 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok07 price_ok08)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok09 price_ok10) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok11 price_ok12)))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok13 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok14 price_ok15)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok16 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok17 price_ok18))) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok19 (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok20 price_ok21)) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok22 price_ok23) (LocalDoubleCut.Six.Page.Permuted.Literals.price_append price_ok24 price_ok25))))) (pagePrices 25) rfl

theorem literal_ok :
    scan (Pages.inspect 6 layout scheme guard address 25) 16 0
      (LocalDoubleCut.Six.Page.Permuted.Literals.literalRemaining loopMask rejectAll paidAll) = true := by kernel_check_true

theorem head_ok :
    LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
      pagePrices pivots guard address 25 = true :=
  LocalDoubleCut.Six.Page.Permuted.Literals.test_of_literals
    (rot:=grid4.rotate) (t:=columns) (l:=layout) (sc:=scheme) (w:=lastPlan)
    (bank:=pagePrices) (ps:=pivots) (guard:=guard) (addr:=address) (y:=25)
    loop_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Page025
