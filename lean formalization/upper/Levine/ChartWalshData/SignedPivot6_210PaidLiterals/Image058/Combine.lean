import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Entry
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price00
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price01
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price02
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price03
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price04
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price05
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price06
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price07
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price08
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price09
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price10
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price11
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price12
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price13
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image058.Price14

namespace Levine.ChartWalshPrice.SignedPivot6_210.Image058

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := (((paid00 ||| (paid01 ||| paid02)) ||| ((paid03 ||| paid04) ||| (paid05 ||| paid06))) ||| (((paid07 ||| paid08) ||| (paid09 ||| paid10)) ||| ((paid11 ||| paid12) ||| (paid13 ||| paid14))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨58, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 price_ok06))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 price_ok08) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok09 price_ok10)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok11 price_ok12) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok13 price_ok14)))) entry.indices rfl
theorem all_ok : paidAll = full 18 := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨58, by decide⟩ = true :=
  Star.Literals.of_all_paid entry_ok scheme_ok paid_ok all_ok

end Levine.ChartWalshPrice.SignedPivot6_210.Image058
