import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68067 : moveTest 68067 = true := by kernel_check_true
private theorem target68067 : target (flat 68067) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68068 : moveTest 68068 = true := by kernel_check_true
private theorem target68068 : target (flat 68068) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68069 : moveTest 68069 = true := by kernel_check_true
private theorem target68069 : target (flat 68069) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68070 : moveTest 68070 = true := by kernel_check_true
private theorem target68070 : target (flat 68070) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68071 : moveTest 68071 = true := by kernel_check_true
private theorem target68071 : target (flat 68071) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68072 : moveTest 68072 = true := by kernel_check_true
private theorem target68072 : target (flat 68072) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68073 : moveTest 68073 = true := by kernel_check_true
private theorem target68073 : target (flat 68073) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68074 : moveTest 68074 = true := by kernel_check_true
private theorem target68074 : target (flat 68074) = 24100 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 68067 ≤ a) (hi : a < 68075) :
    CheckedAddress a := by
  have choice : a = 68067 ∨ a = 68068 ∨ a = 68069 ∨ a = 68070 ∨ a = 68071 ∨ a = 68072 ∨ a = 68073 ∨ a = 68074 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68067]
    exact ⟨move68067, price24095⟩
  · unfold CheckedAddress
    rw [target68068]
    exact ⟨move68068, price24095⟩
  · unfold CheckedAddress
    rw [target68069]
    exact ⟨move68069, price24096⟩
  · unfold CheckedAddress
    rw [target68070]
    exact ⟨move68070, price24095⟩
  · unfold CheckedAddress
    rw [target68071]
    exact ⟨move68071, price24095⟩
  · unfold CheckedAddress
    rw [target68072]
    exact ⟨move68072, price24096⟩
  · unfold CheckedAddress
    rw [target68073]
    exact ⟨move68073, price24100⟩
  · unfold CheckedAddress
    rw [target68074]
    exact ⟨move68074, price24100⟩

end Levine.RankThreeLowCharts.Chart428
