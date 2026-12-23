import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68195 : moveTest 68195 = true := by kernel_check_true
private theorem target68195 : target (flat 68195) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68196 : moveTest 68196 = true := by kernel_check_true
private theorem target68196 : target (flat 68196) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68197 : moveTest 68197 = true := by kernel_check_true
private theorem target68197 : target (flat 68197) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68198 : moveTest 68198 = true := by kernel_check_true
private theorem target68198 : target (flat 68198) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68199 : moveTest 68199 = true := by kernel_check_true
private theorem target68199 : target (flat 68199) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68200 : moveTest 68200 = true := by kernel_check_true
private theorem target68200 : target (flat 68200) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68201 : moveTest 68201 = true := by kernel_check_true
private theorem target68201 : target (flat 68201) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68202 : moveTest 68202 = true := by kernel_check_true
private theorem target68202 : target (flat 68202) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 68195 ≤ a) (hi : a < 68203) :
    CheckedAddress a := by
  have choice : a = 68195 ∨ a = 68196 ∨ a = 68197 ∨ a = 68198 ∨ a = 68199 ∨ a = 68200 ∨ a = 68201 ∨ a = 68202 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68195]
    exact ⟨move68195, price24082⟩
  · unfold CheckedAddress
    rw [target68196]
    exact ⟨move68196, price24082⟩
  · unfold CheckedAddress
    rw [target68197]
    exact ⟨move68197, price24098⟩
  · unfold CheckedAddress
    rw [target68198]
    exact ⟨move68198, price24098⟩
  · unfold CheckedAddress
    rw [target68199]
    exact ⟨move68199, price24095⟩
  · unfold CheckedAddress
    rw [target68200]
    exact ⟨move68200, price24095⟩
  · unfold CheckedAddress
    rw [target68201]
    exact ⟨move68201, price24096⟩
  · unfold CheckedAddress
    rw [target68202]
    exact ⟨move68202, price24098⟩

end Levine.RankThreeLowCharts.Chart428
