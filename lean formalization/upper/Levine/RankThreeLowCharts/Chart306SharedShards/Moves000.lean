import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59698 : moveTest 59698 = true := by kernel_check_true
private theorem target59698 : target (flat 59698) = 19834 := of_decide_eq_true (by kernel_check_true)

private theorem move59699 : moveTest 59699 = true := by kernel_check_true
private theorem target59699 : target (flat 59699) = 19834 := of_decide_eq_true (by kernel_check_true)

private theorem move59700 : moveTest 59700 = true := by kernel_check_true
private theorem target59700 : target (flat 59700) = 19829 := of_decide_eq_true (by kernel_check_true)

private theorem move59701 : moveTest 59701 = true := by kernel_check_true
private theorem target59701 : target (flat 59701) = 19835 := of_decide_eq_true (by kernel_check_true)

private theorem move59702 : moveTest 59702 = true := by kernel_check_true
private theorem target59702 : target (flat 59702) = 19827 := of_decide_eq_true (by kernel_check_true)

private theorem move59703 : moveTest 59703 = true := by kernel_check_true
private theorem target59703 : target (flat 59703) = 19827 := of_decide_eq_true (by kernel_check_true)

private theorem move59704 : moveTest 59704 = true := by kernel_check_true
private theorem target59704 : target (flat 59704) = 19822 := of_decide_eq_true (by kernel_check_true)

private theorem move59705 : moveTest 59705 = true := by kernel_check_true
private theorem target59705 : target (flat 59705) = 19822 := of_decide_eq_true (by kernel_check_true)

private theorem move59706 : moveTest 59706 = true := by kernel_check_true
private theorem target59706 : target (flat 59706) = 19817 := of_decide_eq_true (by kernel_check_true)

private theorem move59707 : moveTest 59707 = true := by kernel_check_true
private theorem target59707 : target (flat 59707) = 19823 := of_decide_eq_true (by kernel_check_true)

private theorem move59708 : moveTest 59708 = true := by kernel_check_true
private theorem target59708 : target (flat 59708) = 19815 := of_decide_eq_true (by kernel_check_true)

private theorem move59709 : moveTest 59709 = true := by kernel_check_true
private theorem target59709 : target (flat 59709) = 19815 := of_decide_eq_true (by kernel_check_true)

private theorem move59710 : moveTest 59710 = true := by kernel_check_true
private theorem target59710 : target (flat 59710) = 19884 := of_decide_eq_true (by kernel_check_true)

private theorem move59711 : moveTest 59711 = true := by kernel_check_true
private theorem target59711 : target (flat 59711) = 19880 := of_decide_eq_true (by kernel_check_true)

private theorem move59712 : moveTest 59712 = true := by kernel_check_true
private theorem target59712 : target (flat 59712) = 19880 := of_decide_eq_true (by kernel_check_true)

private theorem move59713 : moveTest 59713 = true := by kernel_check_true
private theorem target59713 : target (flat 59713) = 19820 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 59698 ≤ a) (hi : a < 59714) :
    CheckedAddress a := by
  have choice : a = 59698 ∨ a = 59699 ∨ a = 59700 ∨ a = 59701 ∨ a = 59702 ∨ a = 59703 ∨ a = 59704 ∨ a = 59705 ∨ a = 59706 ∨ a = 59707 ∨ a = 59708 ∨ a = 59709 ∨ a = 59710 ∨ a = 59711 ∨ a = 59712 ∨ a = 59713 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59698]
    exact ⟨move59698, price19834⟩
  · unfold CheckedAddress
    rw [target59699]
    exact ⟨move59699, price19834⟩
  · unfold CheckedAddress
    rw [target59700]
    exact ⟨move59700, price19829⟩
  · unfold CheckedAddress
    rw [target59701]
    exact ⟨move59701, price19835⟩
  · unfold CheckedAddress
    rw [target59702]
    exact ⟨move59702, price19827⟩
  · unfold CheckedAddress
    rw [target59703]
    exact ⟨move59703, price19827⟩
  · unfold CheckedAddress
    rw [target59704]
    exact ⟨move59704, price19822⟩
  · unfold CheckedAddress
    rw [target59705]
    exact ⟨move59705, price19822⟩
  · unfold CheckedAddress
    rw [target59706]
    exact ⟨move59706, price19817⟩
  · unfold CheckedAddress
    rw [target59707]
    exact ⟨move59707, price19823⟩
  · unfold CheckedAddress
    rw [target59708]
    exact ⟨move59708, price19815⟩
  · unfold CheckedAddress
    rw [target59709]
    exact ⟨move59709, price19815⟩
  · unfold CheckedAddress
    rw [target59710]
    exact ⟨move59710, price19884⟩
  · unfold CheckedAddress
    rw [target59711]
    exact ⟨move59711, price19880⟩
  · unfold CheckedAddress
    rw [target59712]
    exact ⟨move59712, price19880⟩
  · unfold CheckedAddress
    rw [target59713]
    exact ⟨move59713, price19820⟩

end Levine.RankThreeLowCharts.Chart306
