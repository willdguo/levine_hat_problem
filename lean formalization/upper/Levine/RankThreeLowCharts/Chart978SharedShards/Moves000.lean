import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102494 : moveTest 102494 = true := by kernel_check_true
private theorem target102494 : target (flat 102494) = 44292 := of_decide_eq_true (by kernel_check_true)

private theorem move102495 : moveTest 102495 = true := by kernel_check_true
private theorem target102495 : target (flat 102495) = 44293 := of_decide_eq_true (by kernel_check_true)

private theorem move102496 : moveTest 102496 = true := by kernel_check_true
private theorem target102496 : target (flat 102496) = 44268 := of_decide_eq_true (by kernel_check_true)

private theorem move102497 : moveTest 102497 = true := by kernel_check_true
private theorem target102497 : target (flat 102497) = 44298 := of_decide_eq_true (by kernel_check_true)

private theorem move102498 : moveTest 102498 = true := by kernel_check_true
private theorem target102498 : target (flat 102498) = 44260 := of_decide_eq_true (by kernel_check_true)

private theorem move102499 : moveTest 102499 = true := by kernel_check_true
private theorem target102499 : target (flat 102499) = 44283 := of_decide_eq_true (by kernel_check_true)

private theorem move102500 : moveTest 102500 = true := by kernel_check_true
private theorem target102500 : target (flat 102500) = 44290 := of_decide_eq_true (by kernel_check_true)

private theorem move102501 : moveTest 102501 = true := by kernel_check_true
private theorem target102501 : target (flat 102501) = 44291 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 102494 ≤ a) (hi : a < 102502) :
    CheckedAddress a := by
  have choice : a = 102494 ∨ a = 102495 ∨ a = 102496 ∨ a = 102497 ∨ a = 102498 ∨ a = 102499 ∨ a = 102500 ∨ a = 102501 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102494]
    exact ⟨move102494, price44292⟩
  · unfold CheckedAddress
    rw [target102495]
    exact ⟨move102495, price44293⟩
  · unfold CheckedAddress
    rw [target102496]
    exact ⟨move102496, price44268⟩
  · unfold CheckedAddress
    rw [target102497]
    exact ⟨move102497, price44298⟩
  · unfold CheckedAddress
    rw [target102498]
    exact ⟨move102498, price44260⟩
  · unfold CheckedAddress
    rw [target102499]
    exact ⟨move102499, price44283⟩
  · unfold CheckedAddress
    rw [target102500]
    exact ⟨move102500, price44290⟩
  · unfold CheckedAddress
    rw [target102501]
    exact ⟨move102501, price44291⟩

end Levine.RankThreeLowCharts.Chart978
