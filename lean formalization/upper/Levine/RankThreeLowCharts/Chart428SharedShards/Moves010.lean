import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68075 : moveTest 68075 = true := by kernel_check_true
private theorem target68075 : target (flat 68075) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68076 : moveTest 68076 = true := by kernel_check_true
private theorem target68076 : target (flat 68076) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68077 : moveTest 68077 = true := by kernel_check_true
private theorem target68077 : target (flat 68077) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68078 : moveTest 68078 = true := by kernel_check_true
private theorem target68078 : target (flat 68078) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68079 : moveTest 68079 = true := by kernel_check_true
private theorem target68079 : target (flat 68079) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68080 : moveTest 68080 = true := by kernel_check_true
private theorem target68080 : target (flat 68080) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68081 : moveTest 68081 = true := by kernel_check_true
private theorem target68081 : target (flat 68081) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68082 : moveTest 68082 = true := by kernel_check_true
private theorem target68082 : target (flat 68082) = 24087 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 68075 ≤ a) (hi : a < 68083) :
    CheckedAddress a := by
  have choice : a = 68075 ∨ a = 68076 ∨ a = 68077 ∨ a = 68078 ∨ a = 68079 ∨ a = 68080 ∨ a = 68081 ∨ a = 68082 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68075]
    exact ⟨move68075, price24097⟩
  · unfold CheckedAddress
    rw [target68076]
    exact ⟨move68076, price24097⟩
  · unfold CheckedAddress
    rw [target68077]
    exact ⟨move68077, price24079⟩
  · unfold CheckedAddress
    rw [target68078]
    exact ⟨move68078, price24079⟩
  · unfold CheckedAddress
    rw [target68079]
    exact ⟨move68079, price24097⟩
  · unfold CheckedAddress
    rw [target68080]
    exact ⟨move68080, price24097⟩
  · unfold CheckedAddress
    rw [target68081]
    exact ⟨move68081, price24087⟩
  · unfold CheckedAddress
    rw [target68082]
    exact ⟨move68082, price24087⟩

end Levine.RankThreeLowCharts.Chart428
