import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Residue
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price00
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price01
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price02
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price03
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price04
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price05
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price06
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price07
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price08
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price09
import Levine.ChartWalshData.SignedPivot6_67PaidLiterals.Image060.Price10

namespace Levine.ChartWalshPrice.SignedPivot6_67.Image060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := (((paid00 ||| paid01) ||| (paid02 ||| (paid03 ||| paid04))) ||| ((paid05 ||| (paid06 ||| paid07)) ||| (paid08 ||| (paid09 ||| paid10))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨60, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok02 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok06 price_ok07)) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok08 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok09 price_ok10)))) entry.indices rfl
theorem all_ok : paidAll = full 18 ^^^ 2^residualAddress.val := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨60, by decide⟩ = true :=
  Star.Literals.of_singleton entry_ok scheme_ok paid_ok all_ok residual_ok

end Levine.ChartWalshPrice.SignedPivot6_67.Image060
