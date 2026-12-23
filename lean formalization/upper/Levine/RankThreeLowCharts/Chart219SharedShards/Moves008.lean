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

private theorem move45457 : moveTest 45457 = true := by kernel_check_true
private theorem target45457 : target (flat 45457) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45458 : moveTest 45458 = true := by kernel_check_true
private theorem target45458 : target (flat 45458) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45459 : moveTest 45459 = true := by kernel_check_true
private theorem target45459 : target (flat 45459) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45460 : moveTest 45460 = true := by kernel_check_true
private theorem target45460 : target (flat 45460) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45461 : moveTest 45461 = true := by kernel_check_true
private theorem target45461 : target (flat 45461) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45462 : moveTest 45462 = true := by kernel_check_true
private theorem target45462 : target (flat 45462) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45463 : moveTest 45463 = true := by kernel_check_true
private theorem target45463 : target (flat 45463) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45464 : moveTest 45464 = true := by kernel_check_true
private theorem target45464 : target (flat 45464) = 16641 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 45457 ≤ a) (hi : a < 45465) :
    CheckedAddress a := by
  have choice : a = 45457 ∨ a = 45458 ∨ a = 45459 ∨ a = 45460 ∨ a = 45461 ∨ a = 45462 ∨ a = 45463 ∨ a = 45464 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45457]
    exact ⟨move45457, price16643⟩
  · unfold CheckedAddress
    rw [target45458]
    exact ⟨move45458, price16643⟩
  · unfold CheckedAddress
    rw [target45459]
    exact ⟨move45459, price16624⟩
  · unfold CheckedAddress
    rw [target45460]
    exact ⟨move45460, price16623⟩
  · unfold CheckedAddress
    rw [target45461]
    exact ⟨move45461, price16642⟩
  · unfold CheckedAddress
    rw [target45462]
    exact ⟨move45462, price16642⟩
  · unfold CheckedAddress
    rw [target45463]
    exact ⟨move45463, price16641⟩
  · unfold CheckedAddress
    rw [target45464]
    exact ⟨move45464, price16641⟩

end Levine.RankThreeLowCharts.Chart219
