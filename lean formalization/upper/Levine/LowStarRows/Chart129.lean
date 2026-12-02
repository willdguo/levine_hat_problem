import Levine.LowStarTable

namespace Levine.LowStarRows.Chart129

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10365,10725,10965,11085,11445,11565,11805,12165,12291,12699,12971,13107,13515,13651,13923,14331,18555,18915,19155,19275,19635,19755,19995,20355,20485,20893,21165,21301,21709,21845,22117,22525]
  | 1 => [6270,6630,6870,6990,7350,7470,7710,8070,24582,24990,25262,25398,25806,25942,26214,26622]
  | 3 => [408,680,1224,2040,30840,31560,32040,32280]
  | 4 => [816,1360,31440,31920]
  | 5 => [1632,31200]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 129) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 129)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 129) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart129
