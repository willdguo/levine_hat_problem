import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79800 : moveTest 79800 = true := by kernel_check_true
private theorem target79800 : target (flat 79800) = 30597 := of_decide_eq_true (by kernel_check_true)

private theorem move79801 : moveTest 79801 = true := by kernel_check_true
private theorem target79801 : target (flat 79801) = 30605 := of_decide_eq_true (by kernel_check_true)

private theorem move79802 : moveTest 79802 = true := by kernel_check_true
private theorem target79802 : target (flat 79802) = 30633 := of_decide_eq_true (by kernel_check_true)

private theorem move79803 : moveTest 79803 = true := by kernel_check_true
private theorem target79803 : target (flat 79803) = 30617 := of_decide_eq_true (by kernel_check_true)

private theorem move79804 : moveTest 79804 = true := by kernel_check_true
private theorem target79804 : target (flat 79804) = 30596 := of_decide_eq_true (by kernel_check_true)

private theorem move79805 : moveTest 79805 = true := by kernel_check_true
private theorem target79805 : target (flat 79805) = 30604 := of_decide_eq_true (by kernel_check_true)

private theorem move79806 : moveTest 79806 = true := by kernel_check_true
private theorem target79806 : target (flat 79806) = 30632 := of_decide_eq_true (by kernel_check_true)

private theorem move79807 : moveTest 79807 = true := by kernel_check_true
private theorem target79807 : target (flat 79807) = 30616 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 79800 ≤ a) (hi : a < 79808) :
    CheckedAddress a := by
  have choice : a = 79800 ∨ a = 79801 ∨ a = 79802 ∨ a = 79803 ∨ a = 79804 ∨ a = 79805 ∨ a = 79806 ∨ a = 79807 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79800]
    exact ⟨move79800, price30597⟩
  · unfold CheckedAddress
    rw [target79801]
    exact ⟨move79801, price30605⟩
  · unfold CheckedAddress
    rw [target79802]
    exact ⟨move79802, price30633⟩
  · unfold CheckedAddress
    rw [target79803]
    exact ⟨move79803, price30617⟩
  · unfold CheckedAddress
    rw [target79804]
    exact ⟨move79804, price30596⟩
  · unfold CheckedAddress
    rw [target79805]
    exact ⟨move79805, price30604⟩
  · unfold CheckedAddress
    rw [target79806]
    exact ⟨move79806, price30632⟩
  · unfold CheckedAddress
    rw [target79807]
    exact ⟨move79807, price30616⟩

end Levine.RankThreeLowCharts.Chart504
