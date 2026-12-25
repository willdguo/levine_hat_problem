import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Entry
import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Price00
import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Price01
import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Price02
import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Price03
import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Price04
import Levine.ChartWalshData.SignedPivot6_22PaidLiterals.Image053.Price05

namespace Levine.ChartWalshPrice.SignedPivot6_22.Image053

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := ((paid00 ||| (paid01 ||| paid02)) ||| (paid03 ||| (paid04 ||| paid05)))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨53, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok04 price_ok05))) entry.indices rfl
theorem all_ok : paidAll = full 18 := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨53, by decide⟩ = true :=
  Star.Literals.of_all_paid entry_ok scheme_ok paid_ok all_ok

end Levine.ChartWalshPrice.SignedPivot6_22.Image053
