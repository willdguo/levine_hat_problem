import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Residue
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price00
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price01
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price02
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price03
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price04
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price05
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price06
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price07
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price08
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price09
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price10
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price11
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price12
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price13
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price14
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price15
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price16
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price17
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price18
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price19
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price20
import Levine.ChartWalshData.SignedPivot6_440PaidLiterals.Image063.Price21

namespace Levine.ChartWalshPrice.SignedPivot6_440.Image063

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := ((((paid00 ||| paid01) ||| (paid02 ||| (paid03 ||| paid04))) ||| ((paid05 ||| (paid06 ||| paid07)) ||| (paid08 ||| (paid09 ||| paid10)))) ||| (((paid11 ||| paid12) ||| (paid13 ||| (paid14 ||| paid15))) ||| ((paid16 ||| (paid17 ||| paid18)) ||| (paid19 ||| (paid20 ||| paid21)))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨63, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok02 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok06 price_ok07)) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok08 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok09 price_ok10)))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok11 price_ok12) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok13 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok14 price_ok15))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok16 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok17 price_ok18)) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok19 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok20 price_ok21))))) entry.indices rfl
theorem all_ok : paidAll = full 18 ^^^ Star.Literals.compactResidual residualAddresses := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨63, by decide⟩ = true :=
  Star.Literals.of_small_residual entry_ok scheme_ok paid_ok all_ok residual_ok

end Levine.ChartWalshPrice.SignedPivot6_440.Image063
