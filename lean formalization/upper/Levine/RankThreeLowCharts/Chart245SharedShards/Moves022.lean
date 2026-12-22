import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50203 : moveTest 50203 = true := by kernel_check_true
private theorem target50203 : target (flat 50203) = 17126 := of_decide_eq_true (by kernel_check_true)

private theorem move50204 : moveTest 50204 = true := by kernel_check_true
private theorem target50204 : target (flat 50204) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50205 : moveTest 50205 = true := by kernel_check_true
private theorem target50205 : target (flat 50205) = 17115 := of_decide_eq_true (by kernel_check_true)

private theorem move50206 : moveTest 50206 = true := by kernel_check_true
private theorem target50206 : target (flat 50206) = 17106 := of_decide_eq_true (by kernel_check_true)

private theorem move50207 : moveTest 50207 = true := by kernel_check_true
private theorem target50207 : target (flat 50207) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50208 : moveTest 50208 = true := by kernel_check_true
private theorem target50208 : target (flat 50208) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50209 : moveTest 50209 = true := by kernel_check_true
private theorem target50209 : target (flat 50209) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50210 : moveTest 50210 = true := by kernel_check_true
private theorem target50210 : target (flat 50210) = 17114 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 50203 ≤ a) (hi : a < 50211) :
    CheckedAddress a := by
  have choice : a = 50203 ∨ a = 50204 ∨ a = 50205 ∨ a = 50206 ∨ a = 50207 ∨ a = 50208 ∨ a = 50209 ∨ a = 50210 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50203]
    exact ⟨move50203, price17126⟩
  · unfold CheckedAddress
    rw [target50204]
    exact ⟨move50204, price17116⟩
  · unfold CheckedAddress
    rw [target50205]
    exact ⟨move50205, price17115⟩
  · unfold CheckedAddress
    rw [target50206]
    exact ⟨move50206, price17106⟩
  · unfold CheckedAddress
    rw [target50207]
    exact ⟨move50207, price17129⟩
  · unfold CheckedAddress
    rw [target50208]
    exact ⟨move50208, price17114⟩
  · unfold CheckedAddress
    rw [target50209]
    exact ⟨move50209, price17129⟩
  · unfold CheckedAddress
    rw [target50210]
    exact ⟨move50210, price17114⟩

end Levine.RankThreeLowCharts.Chart245
