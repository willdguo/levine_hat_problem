import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98506 : moveTest 98506 = true := by kernel_check_true
private theorem target98506 : target (flat 98506) = 41919 := of_decide_eq_true (by kernel_check_true)

private theorem move98507 : moveTest 98507 = true := by kernel_check_true
private theorem target98507 : target (flat 98507) = 41935 := of_decide_eq_true (by kernel_check_true)

private theorem move98508 : moveTest 98508 = true := by kernel_check_true
private theorem target98508 : target (flat 98508) = 41916 := of_decide_eq_true (by kernel_check_true)

private theorem move98509 : moveTest 98509 = true := by kernel_check_true
private theorem target98509 : target (flat 98509) = 41918 := of_decide_eq_true (by kernel_check_true)

private theorem move98510 : moveTest 98510 = true := by kernel_check_true
private theorem target98510 : target (flat 98510) = 41928 := of_decide_eq_true (by kernel_check_true)

private theorem move98511 : moveTest 98511 = true := by kernel_check_true
private theorem target98511 : target (flat 98511) = 41917 := of_decide_eq_true (by kernel_check_true)

private theorem move98512 : moveTest 98512 = true := by kernel_check_true
private theorem target98512 : target (flat 98512) = 41919 := of_decide_eq_true (by kernel_check_true)

private theorem move98513 : moveTest 98513 = true := by kernel_check_true
private theorem target98513 : target (flat 98513) = 41935 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 98506 ≤ a) (hi : a < 98514) :
    CheckedAddress a := by
  have choice : a = 98506 ∨ a = 98507 ∨ a = 98508 ∨ a = 98509 ∨ a = 98510 ∨ a = 98511 ∨ a = 98512 ∨ a = 98513 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98506]
    exact ⟨move98506, price41919⟩
  · unfold CheckedAddress
    rw [target98507]
    exact ⟨move98507, price41935⟩
  · unfold CheckedAddress
    rw [target98508]
    exact ⟨move98508, price41916⟩
  · unfold CheckedAddress
    rw [target98509]
    exact ⟨move98509, price41918⟩
  · unfold CheckedAddress
    rw [target98510]
    exact ⟨move98510, price41928⟩
  · unfold CheckedAddress
    rw [target98511]
    exact ⟨move98511, price41917⟩
  · unfold CheckedAddress
    rw [target98512]
    exact ⟨move98512, price41919⟩
  · unfold CheckedAddress
    rw [target98513]
    exact ⟨move98513, price41935⟩

end Levine.RankThreeLowCharts.Chart826
