import Levine.ChartWalshData.SignedPivot6_240PaidLiterals.Image059.Entry
import Levine.ChartWalshData.SignedPivot6_240PaidLiterals.Image059.Price00
import Levine.ChartWalshData.SignedPivot6_240PaidLiterals.Image059.Price01

namespace Levine.ChartWalshPrice.SignedPivot6_240.Image059

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := (paid00 ||| paid01)
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨59, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) entry.indices rfl
theorem all_ok : paidAll = full 18 := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨59, by decide⟩ = true :=
  Star.Literals.of_all_paid entry_ok scheme_ok paid_ok all_ok

end Levine.ChartWalshPrice.SignedPivot6_240.Image059
