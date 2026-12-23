import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57793 : moveTest 57793 = true := by kernel_check_true
private theorem target57793 : target (flat 57793) = 19058 := of_decide_eq_true (by kernel_check_true)

private theorem move57794 : moveTest 57794 = true := by kernel_check_true
private theorem target57794 : target (flat 57794) = 19050 := of_decide_eq_true (by kernel_check_true)

private theorem move57795 : moveTest 57795 = true := by kernel_check_true
private theorem target57795 : target (flat 57795) = 19058 := of_decide_eq_true (by kernel_check_true)

private theorem move57796 : moveTest 57796 = true := by kernel_check_true
private theorem target57796 : target (flat 57796) = 19050 := of_decide_eq_true (by kernel_check_true)

private theorem move57797 : moveTest 57797 = true := by kernel_check_true
private theorem target57797 : target (flat 57797) = 19082 := of_decide_eq_true (by kernel_check_true)

private theorem move57798 : moveTest 57798 = true := by kernel_check_true
private theorem target57798 : target (flat 57798) = 19082 := of_decide_eq_true (by kernel_check_true)

private theorem move57799 : moveTest 57799 = true := by kernel_check_true
private theorem target57799 : target (flat 57799) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57800 : moveTest 57800 = true := by kernel_check_true
private theorem target57800 : target (flat 57800) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57801 : moveTest 57801 = true := by kernel_check_true
private theorem target57801 : target (flat 57801) = 19052 := of_decide_eq_true (by kernel_check_true)

private theorem move57802 : moveTest 57802 = true := by kernel_check_true
private theorem target57802 : target (flat 57802) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57803 : moveTest 57803 = true := by kernel_check_true
private theorem target57803 : target (flat 57803) = 19052 := of_decide_eq_true (by kernel_check_true)

private theorem move57804 : moveTest 57804 = true := by kernel_check_true
private theorem target57804 : target (flat 57804) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57805 : moveTest 57805 = true := by kernel_check_true
private theorem target57805 : target (flat 57805) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57806 : moveTest 57806 = true := by kernel_check_true
private theorem target57806 : target (flat 57806) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57807 : moveTest 57807 = true := by kernel_check_true
private theorem target57807 : target (flat 57807) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57808 : moveTest 57808 = true := by kernel_check_true
private theorem target57808 : target (flat 57808) = 19052 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 57793 ≤ a) (hi : a < 57809) :
    CheckedAddress a := by
  have choice : a = 57793 ∨ a = 57794 ∨ a = 57795 ∨ a = 57796 ∨ a = 57797 ∨ a = 57798 ∨ a = 57799 ∨ a = 57800 ∨ a = 57801 ∨ a = 57802 ∨ a = 57803 ∨ a = 57804 ∨ a = 57805 ∨ a = 57806 ∨ a = 57807 ∨ a = 57808 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57793]
    exact ⟨move57793, price19058⟩
  · unfold CheckedAddress
    rw [target57794]
    exact ⟨move57794, price19050⟩
  · unfold CheckedAddress
    rw [target57795]
    exact ⟨move57795, price19058⟩
  · unfold CheckedAddress
    rw [target57796]
    exact ⟨move57796, price19050⟩
  · unfold CheckedAddress
    rw [target57797]
    exact ⟨move57797, price19082⟩
  · unfold CheckedAddress
    rw [target57798]
    exact ⟨move57798, price19082⟩
  · unfold CheckedAddress
    rw [target57799]
    exact ⟨move57799, price19057⟩
  · unfold CheckedAddress
    rw [target57800]
    exact ⟨move57800, price19057⟩
  · unfold CheckedAddress
    rw [target57801]
    exact ⟨move57801, price19052⟩
  · unfold CheckedAddress
    rw [target57802]
    exact ⟨move57802, price19064⟩
  · unfold CheckedAddress
    rw [target57803]
    exact ⟨move57803, price19052⟩
  · unfold CheckedAddress
    rw [target57804]
    exact ⟨move57804, price19064⟩
  · unfold CheckedAddress
    rw [target57805]
    exact ⟨move57805, price19064⟩
  · unfold CheckedAddress
    rw [target57806]
    exact ⟨move57806, price19064⟩
  · unfold CheckedAddress
    rw [target57807]
    exact ⟨move57807, price19057⟩
  · unfold CheckedAddress
    rw [target57808]
    exact ⟨move57808, price19052⟩

end Levine.RankThreeLowCharts.Chart286
