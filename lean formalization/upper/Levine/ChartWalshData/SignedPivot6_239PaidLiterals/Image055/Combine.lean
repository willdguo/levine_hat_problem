import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Entry
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price00
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price01
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price02
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price03
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price04
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price05
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price06
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price07
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price08
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price09
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price10
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price11
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price12
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price13
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price14
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price15
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price16
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price17
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image055.Price18

namespace Levine.ChartWalshPrice.SignedPivot6_239.Image055

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def paidAll : ℕ := ((((paid00 ||| paid01) ||| (paid02 ||| paid03)) ||| ((paid04 ||| paid05) ||| (paid06 ||| (paid07 ||| paid08)))) ||| (((paid09 ||| paid10) ||| (paid11 ||| (paid12 ||| paid13))) ||| ((paid14 ||| paid15) ||| (paid16 ||| (paid17 ||| paid18)))))
theorem paid_ok :
    LocalDoubleCut.SixFrameProposal.Literals.priceReady rotation6 entry (pool.extend plan ⟨55, by decide⟩)
      entry.indices paidAll = true :=
  LocalDoubleCut.SixFrameProposal.Literals.price_reindex (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok00 price_ok01) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok02 price_ok03)) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok04 price_ok05) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok06 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok07 price_ok08)))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok09 price_ok10) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok11 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok12 price_ok13))) (LocalDoubleCut.SixFrameProposal.Literals.price_append (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok14 price_ok15) (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok16 (LocalDoubleCut.SixFrameProposal.Literals.price_append price_ok17 price_ok18))))) entry.indices rfl
theorem all_ok : paidAll = full 18 := by decide +kernel
theorem original_ok : Star.test rotation6 plan pool guard hints bank ⟨55, by decide⟩ = true :=
  Star.Literals.of_all_paid entry_ok scheme_ok paid_ok all_ok

end Levine.ChartWalshPrice.SignedPivot6_239.Image055
