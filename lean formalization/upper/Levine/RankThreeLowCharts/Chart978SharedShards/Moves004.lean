import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102526 : moveTest 102526 = true := by kernel_check_true
private theorem target102526 : target (flat 102526) = 44285 := of_decide_eq_true (by kernel_check_true)

private theorem move102527 : moveTest 102527 = true := by kernel_check_true
private theorem target102527 : target (flat 102527) = 44281 := of_decide_eq_true (by kernel_check_true)

private theorem move102528 : moveTest 102528 = true := by kernel_check_true
private theorem target102528 : target (flat 102528) = 44289 := of_decide_eq_true (by kernel_check_true)

private theorem move102529 : moveTest 102529 = true := by kernel_check_true
private theorem target102529 : target (flat 102529) = 44300 := of_decide_eq_true (by kernel_check_true)

private theorem move102530 : moveTest 102530 = true := by kernel_check_true
private theorem target102530 : target (flat 102530) = 44270 := of_decide_eq_true (by kernel_check_true)

private theorem move102531 : moveTest 102531 = true := by kernel_check_true
private theorem target102531 : target (flat 102531) = 44302 := of_decide_eq_true (by kernel_check_true)

private theorem move102532 : moveTest 102532 = true := by kernel_check_true
private theorem target102532 : target (flat 102532) = 44262 := of_decide_eq_true (by kernel_check_true)

private theorem move102533 : moveTest 102533 = true := by kernel_check_true
private theorem target102533 : target (flat 102533) = 44284 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 102526 ≤ a) (hi : a < 102534) :
    CheckedAddress a := by
  have choice : a = 102526 ∨ a = 102527 ∨ a = 102528 ∨ a = 102529 ∨ a = 102530 ∨ a = 102531 ∨ a = 102532 ∨ a = 102533 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102526]
    exact ⟨move102526, price44285⟩
  · unfold CheckedAddress
    rw [target102527]
    exact ⟨move102527, price44281⟩
  · unfold CheckedAddress
    rw [target102528]
    exact ⟨move102528, price44289⟩
  · unfold CheckedAddress
    rw [target102529]
    exact ⟨move102529, price44300⟩
  · unfold CheckedAddress
    rw [target102530]
    exact ⟨move102530, price44270⟩
  · unfold CheckedAddress
    rw [target102531]
    exact ⟨move102531, price44302⟩
  · unfold CheckedAddress
    rw [target102532]
    exact ⟨move102532, price44262⟩
  · unfold CheckedAddress
    rw [target102533]
    exact ⟨move102533, price44284⟩

end Levine.RankThreeLowCharts.Chart978
