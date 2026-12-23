import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68043 : moveTest 68043 = true := by kernel_check_true
private theorem target68043 : target (flat 68043) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68044 : moveTest 68044 = true := by kernel_check_true
private theorem target68044 : target (flat 68044) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68045 : moveTest 68045 = true := by kernel_check_true
private theorem target68045 : target (flat 68045) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68046 : moveTest 68046 = true := by kernel_check_true
private theorem target68046 : target (flat 68046) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68047 : moveTest 68047 = true := by kernel_check_true
private theorem target68047 : target (flat 68047) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68048 : moveTest 68048 = true := by kernel_check_true
private theorem target68048 : target (flat 68048) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68049 : moveTest 68049 = true := by kernel_check_true
private theorem target68049 : target (flat 68049) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68050 : moveTest 68050 = true := by kernel_check_true
private theorem target68050 : target (flat 68050) = 24103 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 68043 ≤ a) (hi : a < 68051) :
    CheckedAddress a := by
  have choice : a = 68043 ∨ a = 68044 ∨ a = 68045 ∨ a = 68046 ∨ a = 68047 ∨ a = 68048 ∨ a = 68049 ∨ a = 68050 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68043]
    exact ⟨move68043, price24104⟩
  · unfold CheckedAddress
    rw [target68044]
    exact ⟨move68044, price24103⟩
  · unfold CheckedAddress
    rw [target68045]
    exact ⟨move68045, price24104⟩
  · unfold CheckedAddress
    rw [target68046]
    exact ⟨move68046, price24103⟩
  · unfold CheckedAddress
    rw [target68047]
    exact ⟨move68047, price24104⟩
  · unfold CheckedAddress
    rw [target68048]
    exact ⟨move68048, price24103⟩
  · unfold CheckedAddress
    rw [target68049]
    exact ⟨move68049, price24104⟩
  · unfold CheckedAddress
    rw [target68050]
    exact ⟨move68050, price24103⟩

end Levine.RankThreeLowCharts.Chart428
