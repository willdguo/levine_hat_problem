import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Residue
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price00
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price01
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price02
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price03
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price04
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price05
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price06
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price07
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price08
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price09
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price10
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price11
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price12
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price13
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price14
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price15
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price16
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price17
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price18
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price19
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image051.Price20

open private full from Levine.LocalDoubleFullMasks
private def literalFull (d : ℕ) : ℕ := full d

namespace Levine.ChartWalshPrice.SignedPivot6_110.Image051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := ((((paid00 ||| paid01) ||| (paid02 ||| (paid03 ||| paid04))) ||| ((paid05 ||| paid06) ||| (paid07 ||| (paid08 ||| paid09)))) ||| (((paid10 ||| paid11) ||| (paid12 ||| (paid13 ||| paid14))) ||| ((paid15 ||| (paid16 ||| paid17)) ||| (paid18 ||| (paid19 ||| paid20)))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨51, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok02 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 price_ok06) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok08 price_ok09)))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok10 price_ok11) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok12 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok13 price_ok14))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok15 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok16 price_ok17)) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok18 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok19 price_ok20))))) entry.indices rfl
theorem all_ok : paidAll = literalFull 18 ^^^ Star.Literals.compactResidual residualAddresses := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨51, by decide⟩ = true := by
  have all_exact := all_ok
  unfold literalFull at all_exact
  exact Star.Literals.of_small_residual entry_ok scheme_ok paid_ok all_exact residual_ok

end Levine.ChartWalshPrice.SignedPivot6_110.Image051
