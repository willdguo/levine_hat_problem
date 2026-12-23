import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages000
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages001
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages002
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages003
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages004
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages005
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages006
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages007
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages008
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages009
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages010
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages011
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages012
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages013
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages014
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages015
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages016
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages017
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages018
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages019
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages020
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages021
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages022
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages023
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages024
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages025
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages026
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages027
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages028
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages029
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages030
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages031
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages032
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages033
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages034
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages035
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages036
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages037
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages038
import Levine.ChartWalshData.SignedPivot6_444CompactParts.Pages039

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem fullSafe : Pivot.Spaces.Safe 6 444 (Symmetry.addressGate 6 scheme) :=
  LocalDoubleCut.Six.Page.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse (by kernel_check_true)
    (Star.rejects (Archive.dims6 444 (by decide) (by decide)) patterns6 plan pool
      (by decide +kernel) (Star.Pool.of_fast star_ok) valid 66)
    guard_ok pageSteps step_ok
    (combine (combine (combine (combine (combine (combine page0 page1) (combine page2 page4)) (combine (combine page6 page7) (combine page8 page9))) (combine (combine (combine page10 page11) (combine page20 page21)) (combine (combine page22 page24) (combine page25 page26)))) (combine (combine (combine (combine page27 page40) (combine page41 page42)) (combine (combine page43 page44) (combine page46 page47))) (combine (combine (combine page64 page65) (combine page66 page72)) (combine (combine page73 page74) (combine page75 page84))))) (combine (combine (combine (combine (combine page85 page86) (combine page88 page89)) (combine (combine page90 page91) (combine page104 page105))) (combine (combine (combine page106 page107) (combine page128 page129)) (combine (combine page130 page131) (combine page132 page133)))) (combine (combine (combine (combine page134 page148) (combine page149 page150)) (combine (combine page151 page168) (combine page169 page170))) (combine (combine (combine page171 page172) (combine page173 page174)) (combine (combine page188 page189) (combine page190 page191))))))

end Levine.ChartWalshPrice.SignedPivot6_444
