import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68099 : moveTest 68099 = true := by kernel_check_true
private theorem target68099 : target (flat 68099) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68100 : moveTest 68100 = true := by kernel_check_true
private theorem target68100 : target (flat 68100) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68101 : moveTest 68101 = true := by kernel_check_true
private theorem target68101 : target (flat 68101) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68102 : moveTest 68102 = true := by kernel_check_true
private theorem target68102 : target (flat 68102) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68103 : moveTest 68103 = true := by kernel_check_true
private theorem target68103 : target (flat 68103) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68104 : moveTest 68104 = true := by kernel_check_true
private theorem target68104 : target (flat 68104) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68105 : moveTest 68105 = true := by kernel_check_true
private theorem target68105 : target (flat 68105) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68106 : moveTest 68106 = true := by kernel_check_true
private theorem target68106 : target (flat 68106) = 24097 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 68099 ≤ a) (hi : a < 68107) :
    CheckedAddress a := by
  have choice : a = 68099 ∨ a = 68100 ∨ a = 68101 ∨ a = 68102 ∨ a = 68103 ∨ a = 68104 ∨ a = 68105 ∨ a = 68106 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68099]
    exact ⟨move68099, price24100⟩
  · unfold CheckedAddress
    rw [target68100]
    exact ⟨move68100, price24100⟩
  · unfold CheckedAddress
    rw [target68101]
    exact ⟨move68101, price24097⟩
  · unfold CheckedAddress
    rw [target68102]
    exact ⟨move68102, price24097⟩
  · unfold CheckedAddress
    rw [target68103]
    exact ⟨move68103, price24079⟩
  · unfold CheckedAddress
    rw [target68104]
    exact ⟨move68104, price24079⟩
  · unfold CheckedAddress
    rw [target68105]
    exact ⟨move68105, price24097⟩
  · unfold CheckedAddress
    rw [target68106]
    exact ⟨move68106, price24097⟩

end Levine.RankThreeLowCharts.Chart428
