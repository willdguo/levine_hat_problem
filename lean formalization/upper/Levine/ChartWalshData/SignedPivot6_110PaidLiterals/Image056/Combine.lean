import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Residue
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price00
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price01
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price02
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price03
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price04
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price05
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price06
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price07
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price08
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price09
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price10
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price11
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price12
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price13
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price14
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price15
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price16
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price17
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price18
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price19
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price20
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price21
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price22
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price23
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price24
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price25
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price26
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Price27

open private full from Levine.LocalDoubleFullMasks
private def literalFull (d : ℕ) : ℕ := full d

namespace Levine.ChartWalshPrice.SignedPivot6_110.Image056

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := ((((paid00 ||| (paid01 ||| paid02)) ||| ((paid03 ||| paid04) ||| (paid05 ||| paid06))) ||| ((paid07 ||| (paid08 ||| paid09)) ||| ((paid10 ||| paid11) ||| (paid12 ||| paid13)))) ||| (((paid14 ||| (paid15 ||| paid16)) ||| ((paid17 ||| paid18) ||| (paid19 ||| paid20))) ||| ((paid21 ||| (paid22 ||| paid23)) ||| ((paid24 ||| paid25) ||| (paid26 ||| paid27)))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨56, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok01 price_ok02)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok03 price_ok04) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok05 price_ok06))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok08 price_ok09)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok10 price_ok11) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok12 price_ok13)))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok14 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok15 price_ok16)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok17 price_ok18) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok19 price_ok20))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok21 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok22 price_ok23)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok24 price_ok25) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok26 price_ok27))))) entry.indices rfl
theorem all_ok : paidAll = literalFull 18 ^^^ Star.Literals.compactResidual residualAddresses := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨56, by decide⟩ = true := by
  have all_exact := all_ok
  unfold literalFull at all_exact
  exact Star.Literals.of_small_residual entry_ok scheme_ok paid_ok all_exact residual_ok

end Levine.ChartWalshPrice.SignedPivot6_110.Image056
