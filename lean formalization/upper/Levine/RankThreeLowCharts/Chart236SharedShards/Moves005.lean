import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48198 : moveTest 48198 = true := by kernel_check_true
private theorem target48198 : target (flat 48198) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48199 : moveTest 48199 = true := by kernel_check_true
private theorem target48199 : target (flat 48199) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48200 : moveTest 48200 = true := by kernel_check_true
private theorem target48200 : target (flat 48200) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48201 : moveTest 48201 = true := by kernel_check_true
private theorem target48201 : target (flat 48201) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48202 : moveTest 48202 = true := by kernel_check_true
private theorem target48202 : target (flat 48202) = 16928 := of_decide_eq_true (by kernel_check_true)

private theorem move48203 : moveTest 48203 = true := by kernel_check_true
private theorem target48203 : target (flat 48203) = 16920 := of_decide_eq_true (by kernel_check_true)

private theorem move48204 : moveTest 48204 = true := by kernel_check_true
private theorem target48204 : target (flat 48204) = 16923 := of_decide_eq_true (by kernel_check_true)

private theorem move48205 : moveTest 48205 = true := by kernel_check_true
private theorem target48205 : target (flat 48205) = 16914 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 48198 ≤ a) (hi : a < 48206) :
    CheckedAddress a := by
  have choice : a = 48198 ∨ a = 48199 ∨ a = 48200 ∨ a = 48201 ∨ a = 48202 ∨ a = 48203 ∨ a = 48204 ∨ a = 48205 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48198]
    exact ⟨move48198, price16925⟩
  · unfold CheckedAddress
    rw [target48199]
    exact ⟨move48199, price16919⟩
  · unfold CheckedAddress
    rw [target48200]
    exact ⟨move48200, price16922⟩
  · unfold CheckedAddress
    rw [target48201]
    exact ⟨move48201, price16913⟩
  · unfold CheckedAddress
    rw [target48202]
    exact ⟨move48202, price16928⟩
  · unfold CheckedAddress
    rw [target48203]
    exact ⟨move48203, price16920⟩
  · unfold CheckedAddress
    rw [target48204]
    exact ⟨move48204, price16923⟩
  · unfold CheckedAddress
    rw [target48205]
    exact ⟨move48205, price16914⟩

end Levine.RankThreeLowCharts.Chart236
