import Levine.ChartWalshData.SignedPivot6_583Parts.Part094

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem fullSafe : Pivot.Spaces.Safe 6 583 (Symmetry.addressGate 6 scheme) :=
  LocalDoubleCut.Six.Page.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse (by kernel_check_true)
    (Star.rejects (Archive.dims6 583 (by decide) (by decide)) patterns6 plan pool
      (by decide +kernel) (Star.Pool.of_fast star_ok) valid 66)
    guard_ok pageSteps step_ok
    (combine (combine (combine (combine (combine (combine page0 page1) (combine page2 page3)) (combine (combine page4 page5) (combine page6 (combine page7 page8)))) (combine (combine (combine page9 page10) (combine page11 (combine page12 page13))) (combine (combine page14 page15) (combine page16 (combine page18 page19))))) (combine (combine (combine (combine page24 page26) (combine page28 page31)) (combine (combine page32 page33) (combine page36 (combine page37 page48)))) (combine (combine (combine page64 page66) (combine page67 (combine page69 page70))) (combine (combine page71 page72) (combine page73 (combine page74 page76)))))) (combine (combine (combine (combine (combine page77 page79) (combine page80 page82)) (combine (combine page83 page88) (combine page90 (combine page92 page95)))) (combine (combine (combine page96 page101) (combine page112 (combine page128 page129))) (combine (combine page132 page133) (combine page138 (combine page139 page142))))) (combine (combine (combine (combine page143 page144) (combine page154 page159)) (combine (combine page160 page161) (combine page164 (combine page165 page176)))) (combine (combine (combine page192 page197) (combine page202 (combine page207 page208))) (combine (combine page218 page223) (combine page224 (combine page229 page240)))))))

end Levine.ChartWalshPrice.SignedPivot6_583
