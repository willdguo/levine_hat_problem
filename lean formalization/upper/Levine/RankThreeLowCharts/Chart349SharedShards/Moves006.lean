import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62262 : moveTest 62262 = true := by kernel_check_true
private theorem target62262 : target (flat 62262) = 21113 := of_decide_eq_true (by kernel_check_true)

private theorem move62263 : moveTest 62263 = true := by kernel_check_true
private theorem target62263 : target (flat 62263) = 21113 := of_decide_eq_true (by kernel_check_true)

private theorem move62264 : moveTest 62264 = true := by kernel_check_true
private theorem target62264 : target (flat 62264) = 21114 := of_decide_eq_true (by kernel_check_true)

private theorem move62265 : moveTest 62265 = true := by kernel_check_true
private theorem target62265 : target (flat 62265) = 21102 := of_decide_eq_true (by kernel_check_true)

private theorem move62266 : moveTest 62266 = true := by kernel_check_true
private theorem target62266 : target (flat 62266) = 21114 := of_decide_eq_true (by kernel_check_true)

private theorem move62267 : moveTest 62267 = true := by kernel_check_true
private theorem target62267 : target (flat 62267) = 21102 := of_decide_eq_true (by kernel_check_true)

private theorem move62268 : moveTest 62268 = true := by kernel_check_true
private theorem target62268 : target (flat 62268) = 21110 := of_decide_eq_true (by kernel_check_true)

private theorem move62269 : moveTest 62269 = true := by kernel_check_true
private theorem target62269 : target (flat 62269) = 21110 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 62262 ≤ a) (hi : a < 62270) :
    CheckedAddress a := by
  have choice : a = 62262 ∨ a = 62263 ∨ a = 62264 ∨ a = 62265 ∨ a = 62266 ∨ a = 62267 ∨ a = 62268 ∨ a = 62269 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62262]
    exact ⟨move62262, price21113⟩
  · unfold CheckedAddress
    rw [target62263]
    exact ⟨move62263, price21113⟩
  · unfold CheckedAddress
    rw [target62264]
    exact ⟨move62264, price21114⟩
  · unfold CheckedAddress
    rw [target62265]
    exact ⟨move62265, price21102⟩
  · unfold CheckedAddress
    rw [target62266]
    exact ⟨move62266, price21114⟩
  · unfold CheckedAddress
    rw [target62267]
    exact ⟨move62267, price21102⟩
  · unfold CheckedAddress
    rw [target62268]
    exact ⟨move62268, price21110⟩
  · unfold CheckedAddress
    rw [target62269]
    exact ⟨move62269, price21110⟩

end Levine.RankThreeLowCharts.Chart349
