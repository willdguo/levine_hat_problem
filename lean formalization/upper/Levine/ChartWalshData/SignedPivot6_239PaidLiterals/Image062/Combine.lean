import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Residue
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price00
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price01
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price02
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price03
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price04
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price05
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price06
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price07
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price08
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price09
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price10
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price11
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price12
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price13
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price14
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price15
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price16
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price17
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price18
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Price19

namespace Levine.ChartWalshPrice.SignedPivot6_239.Image062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := ((((paid00 ||| paid01) ||| (paid02 ||| (paid03 ||| paid04))) ||| ((paid05 ||| paid06) ||| (paid07 ||| (paid08 ||| paid09)))) ||| (((paid10 ||| paid11) ||| (paid12 ||| (paid13 ||| paid14))) ||| ((paid15 ||| paid16) ||| (paid17 ||| (paid18 ||| paid19)))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨62, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok02 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 price_ok06) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok08 price_ok09)))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok10 price_ok11) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok12 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok13 price_ok14))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok15 price_ok16) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok17 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok18 price_ok19))))) entry.indices rfl
theorem all_ok : paidAll = full 18 ^^^ Star.Literals.compactResidual residualAddresses := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨62, by decide⟩ = true :=
  Star.Literals.of_small_residual entry_ok scheme_ok paid_ok all_ok residual_ok

end Levine.ChartWalshPrice.SignedPivot6_239.Image062
