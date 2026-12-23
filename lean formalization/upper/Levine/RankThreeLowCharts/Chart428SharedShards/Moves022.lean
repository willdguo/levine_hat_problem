import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68171 : moveTest 68171 = true := by kernel_check_true
private theorem target68171 : target (flat 68171) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68172 : moveTest 68172 = true := by kernel_check_true
private theorem target68172 : target (flat 68172) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68173 : moveTest 68173 = true := by kernel_check_true
private theorem target68173 : target (flat 68173) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68174 : moveTest 68174 = true := by kernel_check_true
private theorem target68174 : target (flat 68174) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68175 : moveTest 68175 = true := by kernel_check_true
private theorem target68175 : target (flat 68175) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68176 : moveTest 68176 = true := by kernel_check_true
private theorem target68176 : target (flat 68176) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68177 : moveTest 68177 = true := by kernel_check_true
private theorem target68177 : target (flat 68177) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68178 : moveTest 68178 = true := by kernel_check_true
private theorem target68178 : target (flat 68178) = 24095 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 68171 ≤ a) (hi : a < 68179) :
    CheckedAddress a := by
  have choice : a = 68171 ∨ a = 68172 ∨ a = 68173 ∨ a = 68174 ∨ a = 68175 ∨ a = 68176 ∨ a = 68177 ∨ a = 68178 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68171]
    exact ⟨move68171, price24098⟩
  · unfold CheckedAddress
    rw [target68172]
    exact ⟨move68172, price24098⟩
  · unfold CheckedAddress
    rw [target68173]
    exact ⟨move68173, price24082⟩
  · unfold CheckedAddress
    rw [target68174]
    exact ⟨move68174, price24082⟩
  · unfold CheckedAddress
    rw [target68175]
    exact ⟨move68175, price24098⟩
  · unfold CheckedAddress
    rw [target68176]
    exact ⟨move68176, price24098⟩
  · unfold CheckedAddress
    rw [target68177]
    exact ⟨move68177, price24095⟩
  · unfold CheckedAddress
    rw [target68178]
    exact ⟨move68178, price24095⟩

end Levine.RankThreeLowCharts.Chart428
