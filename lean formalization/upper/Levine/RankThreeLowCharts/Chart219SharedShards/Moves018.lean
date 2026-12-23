import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45537 : moveTest 45537 = true := by kernel_check_true
private theorem target45537 : target (flat 45537) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45538 : moveTest 45538 = true := by kernel_check_true
private theorem target45538 : target (flat 45538) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45539 : moveTest 45539 = true := by kernel_check_true
private theorem target45539 : target (flat 45539) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45540 : moveTest 45540 = true := by kernel_check_true
private theorem target45540 : target (flat 45540) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45541 : moveTest 45541 = true := by kernel_check_true
private theorem target45541 : target (flat 45541) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45542 : moveTest 45542 = true := by kernel_check_true
private theorem target45542 : target (flat 45542) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45543 : moveTest 45543 = true := by kernel_check_true
private theorem target45543 : target (flat 45543) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45544 : moveTest 45544 = true := by kernel_check_true
private theorem target45544 : target (flat 45544) = 16641 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 45537 ≤ a) (hi : a < 45545) :
    CheckedAddress a := by
  have choice : a = 45537 ∨ a = 45538 ∨ a = 45539 ∨ a = 45540 ∨ a = 45541 ∨ a = 45542 ∨ a = 45543 ∨ a = 45544 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45537]
    exact ⟨move45537, price16644⟩
  · unfold CheckedAddress
    rw [target45538]
    exact ⟨move45538, price16644⟩
  · unfold CheckedAddress
    rw [target45539]
    exact ⟨move45539, price16624⟩
  · unfold CheckedAddress
    rw [target45540]
    exact ⟨move45540, price16623⟩
  · unfold CheckedAddress
    rw [target45541]
    exact ⟨move45541, price16642⟩
  · unfold CheckedAddress
    rw [target45542]
    exact ⟨move45542, price16642⟩
  · unfold CheckedAddress
    rw [target45543]
    exact ⟨move45543, price16641⟩
  · unfold CheckedAddress
    rw [target45544]
    exact ⟨move45544, price16641⟩

end Levine.RankThreeLowCharts.Chart219
