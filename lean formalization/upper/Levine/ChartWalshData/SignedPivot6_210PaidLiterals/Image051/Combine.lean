import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Residue
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price00
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price01
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price02
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price03
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price04
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price05
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price06
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price07
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price08
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price09
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price10
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price11
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price12
import Levine.ChartWalshData.SignedPivot6_210PaidLiterals.Image051.Price13

namespace Levine.ChartWalshPrice.SignedPivot6_210.Image051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := (((paid00 ||| (paid01 ||| paid02)) ||| ((paid03 ||| paid04) ||| (paid05 ||| paid06))) ||| ((paid07 ||| (paid08 ||| paid09)) ||| ((paid10 ||| paid11) ||| (paid12 ||| paid13))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨51, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 price_ok06))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok08 price_ok09)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok10 price_ok11) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok12 price_ok13)))) entry.indices rfl
theorem all_ok : paidAll = full 18 ^^^ Star.Literals.compactResidual residualAddresses := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨51, by decide⟩ = true :=
  Star.Literals.of_small_residual entry_ok scheme_ok paid_ok all_ok residual_ok

end Levine.ChartWalshPrice.SignedPivot6_210.Image051
