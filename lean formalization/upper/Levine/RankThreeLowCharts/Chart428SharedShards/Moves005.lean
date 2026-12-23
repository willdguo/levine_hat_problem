import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68035 : moveTest 68035 = true := by kernel_check_true
private theorem target68035 : target (flat 68035) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68036 : moveTest 68036 = true := by kernel_check_true
private theorem target68036 : target (flat 68036) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68037 : moveTest 68037 = true := by kernel_check_true
private theorem target68037 : target (flat 68037) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68038 : moveTest 68038 = true := by kernel_check_true
private theorem target68038 : target (flat 68038) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68039 : moveTest 68039 = true := by kernel_check_true
private theorem target68039 : target (flat 68039) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68040 : moveTest 68040 = true := by kernel_check_true
private theorem target68040 : target (flat 68040) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68041 : moveTest 68041 = true := by kernel_check_true
private theorem target68041 : target (flat 68041) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68042 : moveTest 68042 = true := by kernel_check_true
private theorem target68042 : target (flat 68042) = 24102 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 68035 ≤ a) (hi : a < 68043) :
    CheckedAddress a := by
  have choice : a = 68035 ∨ a = 68036 ∨ a = 68037 ∨ a = 68038 ∨ a = 68039 ∨ a = 68040 ∨ a = 68041 ∨ a = 68042 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68035]
    exact ⟨move68035, price24102⟩
  · unfold CheckedAddress
    rw [target68036]
    exact ⟨move68036, price24102⟩
  · unfold CheckedAddress
    rw [target68037]
    exact ⟨move68037, price24102⟩
  · unfold CheckedAddress
    rw [target68038]
    exact ⟨move68038, price24102⟩
  · unfold CheckedAddress
    rw [target68039]
    exact ⟨move68039, price24102⟩
  · unfold CheckedAddress
    rw [target68040]
    exact ⟨move68040, price24102⟩
  · unfold CheckedAddress
    rw [target68041]
    exact ⟨move68041, price24102⟩
  · unfold CheckedAddress
    rw [target68042]
    exact ⟨move68042, price24102⟩

end Levine.RankThreeLowCharts.Chart428
