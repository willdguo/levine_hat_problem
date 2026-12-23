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

private theorem move79792 : moveTest 79792 = true := by kernel_check_true
private theorem target79792 : target (flat 79792) = 30597 := of_decide_eq_true (by kernel_check_true)

private theorem move79793 : moveTest 79793 = true := by kernel_check_true
private theorem target79793 : target (flat 79793) = 30605 := of_decide_eq_true (by kernel_check_true)

private theorem move79794 : moveTest 79794 = true := by kernel_check_true
private theorem target79794 : target (flat 79794) = 30596 := of_decide_eq_true (by kernel_check_true)

private theorem move79795 : moveTest 79795 = true := by kernel_check_true
private theorem target79795 : target (flat 79795) = 30604 := of_decide_eq_true (by kernel_check_true)

private theorem move79796 : moveTest 79796 = true := by kernel_check_true
private theorem target79796 : target (flat 79796) = 30633 := of_decide_eq_true (by kernel_check_true)

private theorem move79797 : moveTest 79797 = true := by kernel_check_true
private theorem target79797 : target (flat 79797) = 30632 := of_decide_eq_true (by kernel_check_true)

private theorem move79798 : moveTest 79798 = true := by kernel_check_true
private theorem target79798 : target (flat 79798) = 30617 := of_decide_eq_true (by kernel_check_true)

private theorem move79799 : moveTest 79799 = true := by kernel_check_true
private theorem target79799 : target (flat 79799) = 30616 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 79792 ≤ a) (hi : a < 79800) :
    CheckedAddress a := by
  have choice : a = 79792 ∨ a = 79793 ∨ a = 79794 ∨ a = 79795 ∨ a = 79796 ∨ a = 79797 ∨ a = 79798 ∨ a = 79799 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79792]
    exact ⟨move79792, price30597⟩
  · unfold CheckedAddress
    rw [target79793]
    exact ⟨move79793, price30605⟩
  · unfold CheckedAddress
    rw [target79794]
    exact ⟨move79794, price30596⟩
  · unfold CheckedAddress
    rw [target79795]
    exact ⟨move79795, price30604⟩
  · unfold CheckedAddress
    rw [target79796]
    exact ⟨move79796, price30633⟩
  · unfold CheckedAddress
    rw [target79797]
    exact ⟨move79797, price30632⟩
  · unfold CheckedAddress
    rw [target79798]
    exact ⟨move79798, price30617⟩
  · unfold CheckedAddress
    rw [target79799]
    exact ⟨move79799, price30616⟩

end Levine.RankThreeLowCharts.Chart504
