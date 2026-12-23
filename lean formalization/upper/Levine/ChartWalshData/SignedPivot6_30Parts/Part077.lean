import Levine.ChartWalshData.SignedPivot6_30Parts.Part076

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem fullSafe : Pivot.Spaces.Safe 6 30 (Symmetry.addressGate 6 scheme) :=
  LocalDoubleCut.Six.Page.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse (by kernel_check_true)
    (Star.rejects (Archive.dims6 30 (by decide) (by decide)) patterns6 plan pool
      (by decide +kernel) (Star.Pool.of_fast star_ok) valid 66)
    guard_ok pageSteps step_ok
    (combine (combine (combine (combine (combine page0 (combine page1 page2)) (combine (combine page3 page4) (combine page5 page6))) (combine (combine page7 (combine page9 page11)) (combine (combine page12 page13) (combine page14 page15)))) (combine (combine (combine page17 (combine page18 page19)) (combine (combine page21 page22) (combine page23 page25))) (combine (combine (combine page27 page29) (combine page30 page31)) (combine (combine page33 page35) (combine page37 page43))))) (combine (combine (combine (combine page47 (combine page51 page55)) (combine (combine page63 page64) (combine page66 page67))) (combine (combine page72 (combine page74 page76)) (combine (combine page79 page81) (combine page82 page83)))) (combine (combine (combine page89 (combine page91 page93)) (combine (combine page94 page96) (combine page98 page106))) (combine (combine (combine page112 page113) (combine page115 page123)) (combine (combine page127 page192) (combine page209 page243))))))

end Levine.ChartWalshPrice.SignedPivot6_30
