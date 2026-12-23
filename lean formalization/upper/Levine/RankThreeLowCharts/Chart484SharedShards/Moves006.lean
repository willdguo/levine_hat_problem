import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77679 : moveTest 77679 = true := by kernel_check_true
private theorem target77679 : target (flat 77679) = 29701 := of_decide_eq_true (by kernel_check_true)

private theorem move77680 : moveTest 77680 = true := by kernel_check_true
private theorem target77680 : target (flat 77680) = 29704 := of_decide_eq_true (by kernel_check_true)

private theorem move77681 : moveTest 77681 = true := by kernel_check_true
private theorem target77681 : target (flat 77681) = 29687 := of_decide_eq_true (by kernel_check_true)

private theorem move77682 : moveTest 77682 = true := by kernel_check_true
private theorem target77682 : target (flat 77682) = 29680 := of_decide_eq_true (by kernel_check_true)

private theorem move77683 : moveTest 77683 = true := by kernel_check_true
private theorem target77683 : target (flat 77683) = 29684 := of_decide_eq_true (by kernel_check_true)

private theorem move77684 : moveTest 77684 = true := by kernel_check_true
private theorem target77684 : target (flat 77684) = 29679 := of_decide_eq_true (by kernel_check_true)

private theorem move77685 : moveTest 77685 = true := by kernel_check_true
private theorem target77685 : target (flat 77685) = 29672 := of_decide_eq_true (by kernel_check_true)

private theorem move77686 : moveTest 77686 = true := by kernel_check_true
private theorem target77686 : target (flat 77686) = 29708 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 77679 ≤ a) (hi : a < 77687) :
    CheckedAddress a := by
  have choice : a = 77679 ∨ a = 77680 ∨ a = 77681 ∨ a = 77682 ∨ a = 77683 ∨ a = 77684 ∨ a = 77685 ∨ a = 77686 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77679]
    exact ⟨move77679, price29701⟩
  · unfold CheckedAddress
    rw [target77680]
    exact ⟨move77680, price29704⟩
  · unfold CheckedAddress
    rw [target77681]
    exact ⟨move77681, price29687⟩
  · unfold CheckedAddress
    rw [target77682]
    exact ⟨move77682, price29680⟩
  · unfold CheckedAddress
    rw [target77683]
    exact ⟨move77683, price29684⟩
  · unfold CheckedAddress
    rw [target77684]
    exact ⟨move77684, price29679⟩
  · unfold CheckedAddress
    rw [target77685]
    exact ⟨move77685, price29672⟩
  · unfold CheckedAddress
    rw [target77686]
    exact ⟨move77686, price29708⟩

end Levine.RankThreeLowCharts.Chart484
