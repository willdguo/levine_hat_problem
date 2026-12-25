import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Entry
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price00
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price01
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price02
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price03
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price04
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price05
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price06
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price07
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image065.Price08

namespace Levine.ChartWalshPrice.SignedPivot6_67.Image065

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := (((paid00 ||| paid01) ||| (paid02 ||| paid03)) ||| ((paid04 ||| paid05) ||| (paid06 ||| (paid07 ||| paid08))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨65, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok02 price_ok03)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok04 price_ok05) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok06 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 price_ok08)))) entry.indices rfl
theorem all_ok : paidAll = full 18 := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨65, by decide⟩ = true :=
  Star.Literals.of_all_paid entry_ok scheme_ok paid_ok all_ok

end Levine.ChartWalshPrice.SignedPivot6_67.Image065
