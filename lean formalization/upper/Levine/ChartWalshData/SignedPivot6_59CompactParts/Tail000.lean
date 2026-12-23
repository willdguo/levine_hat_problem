import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages000
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages001
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages002
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages003
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages004
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages005
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages006
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages007
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages008
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages009
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages010
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages011
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages012
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages013
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages014
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages015
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages016
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages017
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages018
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages019
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages020
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages021
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages022
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages023
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages024
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages025
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages026
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages027
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages028
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages029
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages030
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages031
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages032
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages033
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages034
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages035
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages036
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages037
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages038
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages039
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages040
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages041
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages042
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages043
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages044
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages045
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages046
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages047
import Levine.ChartWalshData.SignedPivot6_59CompactParts.Pages048

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem fullSafe : Pivot.Spaces.Safe 6 59 (Symmetry.addressGate 6 scheme) :=
  LocalDoubleCut.Six.Page.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse (by kernel_check_true)
    (Star.rejects (Archive.dims6 59 (by decide) (by decide)) patterns6 plan pool
      (by decide +kernel) (Star.Pool.of_fast star_ok) valid 66)
    guard_ok pageSteps step_ok
    (combine (combine (combine (combine (combine (combine page0 page1) (combine page2 (combine page4 page5))) (combine (combine page6 (combine page7 page8)) (combine page9 (combine page10 page11)))) (combine (combine (combine page12 page13) (combine page14 (combine page15 page20))) (combine (combine page21 (combine page23 page28)) (combine page29 (combine page30 page52))))) (combine (combine (combine (combine page53 page54) (combine page64 (combine page65 page66))) (combine (combine page67 (combine page68 page69)) (combine page70 (combine page71 page72)))) (combine (combine (combine page73 page74) (combine page75 (combine page76 page77))) (combine (combine page78 (combine page79 page80)) (combine page81 (combine page82 page83)))))) (combine (combine (combine (combine (combine page84 page85) (combine page86 (combine page87 page88))) (combine (combine page89 (combine page90 page91)) (combine page96 (combine page97 page98)))) (combine (combine (combine page99 page100) (combine page101 (combine page102 page103))) (combine (combine page112 (combine page113 page114)) (combine page115 (combine page128 page129))))) (combine (combine (combine (combine page130 page132) (combine page133 (combine page134 page135))) (combine (combine page136 (combine page137 page139)) (combine page148 (combine page149 page150)))) (combine (combine (combine page151 page152) (combine page153 (combine page154 page155))) (combine (combine page156 (combine page157 page158)) (combine page168 (combine page169 page170)))))))

end Levine.ChartWalshPrice.SignedPivot6_59
