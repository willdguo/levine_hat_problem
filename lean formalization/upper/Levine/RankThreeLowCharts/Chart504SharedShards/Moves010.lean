import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79760 : moveTest 79760 = true := by kernel_check_true
private theorem target79760 : target (flat 79760) = 30598 := of_decide_eq_true (by kernel_check_true)

private theorem move79761 : moveTest 79761 = true := by kernel_check_true
private theorem target79761 : target (flat 79761) = 30606 := of_decide_eq_true (by kernel_check_true)

private theorem move79762 : moveTest 79762 = true := by kernel_check_true
private theorem target79762 : target (flat 79762) = 30634 := of_decide_eq_true (by kernel_check_true)

private theorem move79763 : moveTest 79763 = true := by kernel_check_true
private theorem target79763 : target (flat 79763) = 30618 := of_decide_eq_true (by kernel_check_true)

private theorem move79764 : moveTest 79764 = true := by kernel_check_true
private theorem target79764 : target (flat 79764) = 30598 := of_decide_eq_true (by kernel_check_true)

private theorem move79765 : moveTest 79765 = true := by kernel_check_true
private theorem target79765 : target (flat 79765) = 30606 := of_decide_eq_true (by kernel_check_true)

private theorem move79766 : moveTest 79766 = true := by kernel_check_true
private theorem target79766 : target (flat 79766) = 30634 := of_decide_eq_true (by kernel_check_true)

private theorem move79767 : moveTest 79767 = true := by kernel_check_true
private theorem target79767 : target (flat 79767) = 30618 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 79760 ≤ a) (hi : a < 79768) :
    CheckedAddress a := by
  have choice : a = 79760 ∨ a = 79761 ∨ a = 79762 ∨ a = 79763 ∨ a = 79764 ∨ a = 79765 ∨ a = 79766 ∨ a = 79767 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79760]
    exact ⟨move79760, price30598⟩
  · unfold CheckedAddress
    rw [target79761]
    exact ⟨move79761, price30606⟩
  · unfold CheckedAddress
    rw [target79762]
    exact ⟨move79762, price30634⟩
  · unfold CheckedAddress
    rw [target79763]
    exact ⟨move79763, price30618⟩
  · unfold CheckedAddress
    rw [target79764]
    exact ⟨move79764, price30598⟩
  · unfold CheckedAddress
    rw [target79765]
    exact ⟨move79765, price30606⟩
  · unfold CheckedAddress
    rw [target79766]
    exact ⟨move79766, price30634⟩
  · unfold CheckedAddress
    rw [target79767]
    exact ⟨move79767, price30618⟩

end Levine.RankThreeLowCharts.Chart504
