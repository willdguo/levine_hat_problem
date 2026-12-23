import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77695 : moveTest 77695 = true := by kernel_check_true
private theorem target77695 : target (flat 77695) = 29684 := of_decide_eq_true (by kernel_check_true)

private theorem move77696 : moveTest 77696 = true := by kernel_check_true
private theorem target77696 : target (flat 77696) = 29680 := of_decide_eq_true (by kernel_check_true)

private theorem move77697 : moveTest 77697 = true := by kernel_check_true
private theorem target77697 : target (flat 77697) = 29683 := of_decide_eq_true (by kernel_check_true)

private theorem move77698 : moveTest 77698 = true := by kernel_check_true
private theorem target77698 : target (flat 77698) = 29679 := of_decide_eq_true (by kernel_check_true)

private theorem move77699 : moveTest 77699 = true := by kernel_check_true
private theorem target77699 : target (flat 77699) = 29673 := of_decide_eq_true (by kernel_check_true)

private theorem move77700 : moveTest 77700 = true := by kernel_check_true
private theorem target77700 : target (flat 77700) = 29672 := of_decide_eq_true (by kernel_check_true)

private theorem move77701 : moveTest 77701 = true := by kernel_check_true
private theorem target77701 : target (flat 77701) = 29709 := of_decide_eq_true (by kernel_check_true)

private theorem move77702 : moveTest 77702 = true := by kernel_check_true
private theorem target77702 : target (flat 77702) = 29708 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 77695 ≤ a) (hi : a < 77703) :
    CheckedAddress a := by
  have choice : a = 77695 ∨ a = 77696 ∨ a = 77697 ∨ a = 77698 ∨ a = 77699 ∨ a = 77700 ∨ a = 77701 ∨ a = 77702 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77695]
    exact ⟨move77695, price29684⟩
  · unfold CheckedAddress
    rw [target77696]
    exact ⟨move77696, price29680⟩
  · unfold CheckedAddress
    rw [target77697]
    exact ⟨move77697, price29683⟩
  · unfold CheckedAddress
    rw [target77698]
    exact ⟨move77698, price29679⟩
  · unfold CheckedAddress
    rw [target77699]
    exact ⟨move77699, price29673⟩
  · unfold CheckedAddress
    rw [target77700]
    exact ⟨move77700, price29672⟩
  · unfold CheckedAddress
    rw [target77701]
    exact ⟨move77701, price29709⟩
  · unfold CheckedAddress
    rw [target77702]
    exact ⟨move77702, price29708⟩

end Levine.RankThreeLowCharts.Chart484
