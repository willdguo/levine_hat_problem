import Levine.ChartWalshData.SignedPivot6_8Parts.Part068

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem fullSafe : Pivot.Spaces.Safe 6 8 (Symmetry.addressGate 6 scheme) :=
  LocalDoubleCut.Six.Page.Permuted.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse (by kernel_check_true)
    (Star.rejects (Archive.dims6 8 (by decide) (by decide)) patterns6 plan pool
      (by decide +kernel) (Star.Pool.of_fast star_ok) valid 66)
    guard_ok pageSteps step_ok
    (combine (combine (combine (combine (combine page0 page1) (combine page2 (combine page3 page5))) (combine (combine page6 (combine page7 page9)) (combine page11 (combine page15 page20)))) (combine (combine (combine page21 (combine page22 page23)) (combine page24 (combine page25 page26))) (combine (combine page27 (combine page28 page29)) (combine page30 (combine page31 page41))))) (combine (combine (combine (combine page42 page43) (combine page44 (combine page46 page47))) (combine (combine page60 (combine page61 page62)) (combine page63 (combine page64 page66)))) (combine (combine (combine page67 (combine page72 page74)) (combine page76 (combine page79 page104))) (combine (combine page106 (combine page109 page127)) (combine page149 (combine page191 page192))))))

end Levine.ChartWalshPrice.SignedPivot6_8
