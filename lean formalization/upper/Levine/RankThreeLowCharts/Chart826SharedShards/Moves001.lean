import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98474 : moveTest 98474 = true := by kernel_check_true
private theorem target98474 : target (flat 98474) = 41939 := of_decide_eq_true (by kernel_check_true)

private theorem move98475 : moveTest 98475 = true := by kernel_check_true
private theorem target98475 : target (flat 98475) = 41940 := of_decide_eq_true (by kernel_check_true)

private theorem move98476 : moveTest 98476 = true := by kernel_check_true
private theorem target98476 : target (flat 98476) = 41926 := of_decide_eq_true (by kernel_check_true)

private theorem move98477 : moveTest 98477 = true := by kernel_check_true
private theorem target98477 : target (flat 98477) = 41927 := of_decide_eq_true (by kernel_check_true)

private theorem move98478 : moveTest 98478 = true := by kernel_check_true
private theorem target98478 : target (flat 98478) = 41933 := of_decide_eq_true (by kernel_check_true)

private theorem move98479 : moveTest 98479 = true := by kernel_check_true
private theorem target98479 : target (flat 98479) = 41934 := of_decide_eq_true (by kernel_check_true)

private theorem move98480 : moveTest 98480 = true := by kernel_check_true
private theorem target98480 : target (flat 98480) = 41941 := of_decide_eq_true (by kernel_check_true)

private theorem move98481 : moveTest 98481 = true := by kernel_check_true
private theorem target98481 : target (flat 98481) = 41924 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 98474 ≤ a) (hi : a < 98482) :
    CheckedAddress a := by
  have choice : a = 98474 ∨ a = 98475 ∨ a = 98476 ∨ a = 98477 ∨ a = 98478 ∨ a = 98479 ∨ a = 98480 ∨ a = 98481 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98474]
    exact ⟨move98474, price41939⟩
  · unfold CheckedAddress
    rw [target98475]
    exact ⟨move98475, price41940⟩
  · unfold CheckedAddress
    rw [target98476]
    exact ⟨move98476, price41926⟩
  · unfold CheckedAddress
    rw [target98477]
    exact ⟨move98477, price41927⟩
  · unfold CheckedAddress
    rw [target98478]
    exact ⟨move98478, price41933⟩
  · unfold CheckedAddress
    rw [target98479]
    exact ⟨move98479, price41934⟩
  · unfold CheckedAddress
    rw [target98480]
    exact ⟨move98480, price41941⟩
  · unfold CheckedAddress
    rw [target98481]
    exact ⟨move98481, price41924⟩

end Levine.RankThreeLowCharts.Chart826
