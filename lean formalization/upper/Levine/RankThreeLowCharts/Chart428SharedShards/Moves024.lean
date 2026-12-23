import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68187 : moveTest 68187 = true := by kernel_check_true
private theorem target68187 : target (flat 68187) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68188 : moveTest 68188 = true := by kernel_check_true
private theorem target68188 : target (flat 68188) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68189 : moveTest 68189 = true := by kernel_check_true
private theorem target68189 : target (flat 68189) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68190 : moveTest 68190 = true := by kernel_check_true
private theorem target68190 : target (flat 68190) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68191 : moveTest 68191 = true := by kernel_check_true
private theorem target68191 : target (flat 68191) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68192 : moveTest 68192 = true := by kernel_check_true
private theorem target68192 : target (flat 68192) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68193 : moveTest 68193 = true := by kernel_check_true
private theorem target68193 : target (flat 68193) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68194 : moveTest 68194 = true := by kernel_check_true
private theorem target68194 : target (flat 68194) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 68187 ≤ a) (hi : a < 68195) :
    CheckedAddress a := by
  have choice : a = 68187 ∨ a = 68188 ∨ a = 68189 ∨ a = 68190 ∨ a = 68191 ∨ a = 68192 ∨ a = 68193 ∨ a = 68194 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68187]
    exact ⟨move68187, price24098⟩
  · unfold CheckedAddress
    rw [target68188]
    exact ⟨move68188, price24098⟩
  · unfold CheckedAddress
    rw [target68189]
    exact ⟨move68189, price24100⟩
  · unfold CheckedAddress
    rw [target68190]
    exact ⟨move68190, price24082⟩
  · unfold CheckedAddress
    rw [target68191]
    exact ⟨move68191, price24100⟩
  · unfold CheckedAddress
    rw [target68192]
    exact ⟨move68192, price24100⟩
  · unfold CheckedAddress
    rw [target68193]
    exact ⟨move68193, price24098⟩
  · unfold CheckedAddress
    rw [target68194]
    exact ⟨move68194, price24098⟩

end Levine.RankThreeLowCharts.Chart428
