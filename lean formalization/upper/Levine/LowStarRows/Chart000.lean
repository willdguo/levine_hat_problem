import Levine.LowStarTable

namespace Levine.LowStarRows.Chart000

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10945,10949,10961,10965,11561,11565,11577,11581,13091,13095,13107,13111,13515,13519,13531,13535,19275,19279,19291,19295,19619,19623,19635,19639,21161,21165,21177,21181,21825,21829,21841,21845]
  | 1 => [6626,6630,6642,6646,7690,7694,7706,7710,24970,24974,24986,24990,26210,26214,26226,26230]
  | 2 => [4,20,2028,2044,30828,30844,32644,32660]
  | 3 => [2024,2040,30824,30840]
  | 4 => [16,32656]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 0) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 0)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 0) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart000
