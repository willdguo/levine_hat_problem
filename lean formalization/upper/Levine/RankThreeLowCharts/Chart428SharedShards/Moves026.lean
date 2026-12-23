import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68203 : moveTest 68203 = true := by kernel_check_true
private theorem target68203 : target (flat 68203) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68204 : moveTest 68204 = true := by kernel_check_true
private theorem target68204 : target (flat 68204) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68205 : moveTest 68205 = true := by kernel_check_true
private theorem target68205 : target (flat 68205) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68206 : moveTest 68206 = true := by kernel_check_true
private theorem target68206 : target (flat 68206) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68207 : moveTest 68207 = true := by kernel_check_true
private theorem target68207 : target (flat 68207) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68208 : moveTest 68208 = true := by kernel_check_true
private theorem target68208 : target (flat 68208) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68209 : moveTest 68209 = true := by kernel_check_true
private theorem target68209 : target (flat 68209) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68210 : moveTest 68210 = true := by kernel_check_true
private theorem target68210 : target (flat 68210) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 68203 ≤ a) (hi : a < 68211) :
    CheckedAddress a := by
  have choice : a = 68203 ∨ a = 68204 ∨ a = 68205 ∨ a = 68206 ∨ a = 68207 ∨ a = 68208 ∨ a = 68209 ∨ a = 68210 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68203]
    exact ⟨move68203, price24098⟩
  · unfold CheckedAddress
    rw [target68204]
    exact ⟨move68204, price24100⟩
  · unfold CheckedAddress
    rw [target68205]
    exact ⟨move68205, price24082⟩
  · unfold CheckedAddress
    rw [target68206]
    exact ⟨move68206, price24096⟩
  · unfold CheckedAddress
    rw [target68207]
    exact ⟨move68207, price24095⟩
  · unfold CheckedAddress
    rw [target68208]
    exact ⟨move68208, price24095⟩
  · unfold CheckedAddress
    rw [target68209]
    exact ⟨move68209, price24098⟩
  · unfold CheckedAddress
    rw [target68210]
    exact ⟨move68210, price24098⟩

end Levine.RankThreeLowCharts.Chart428
