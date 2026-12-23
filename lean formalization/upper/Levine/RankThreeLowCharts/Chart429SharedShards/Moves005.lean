import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68747 : moveTest 68747 = true := by kernel_check_true
private theorem target68747 : target (flat 68747) = 24157 := of_decide_eq_true (by kernel_check_true)

private theorem move68748 : moveTest 68748 = true := by kernel_check_true
private theorem target68748 : target (flat 68748) = 24129 := of_decide_eq_true (by kernel_check_true)

private theorem move68749 : moveTest 68749 = true := by kernel_check_true
private theorem target68749 : target (flat 68749) = 24117 := of_decide_eq_true (by kernel_check_true)

private theorem move68750 : moveTest 68750 = true := by kernel_check_true
private theorem target68750 : target (flat 68750) = 24181 := of_decide_eq_true (by kernel_check_true)

private theorem move68751 : moveTest 68751 = true := by kernel_check_true
private theorem target68751 : target (flat 68751) = 24158 := of_decide_eq_true (by kernel_check_true)

private theorem move68752 : moveTest 68752 = true := by kernel_check_true
private theorem target68752 : target (flat 68752) = 24189 := of_decide_eq_true (by kernel_check_true)

private theorem move68753 : moveTest 68753 = true := by kernel_check_true
private theorem target68753 : target (flat 68753) = 24193 := of_decide_eq_true (by kernel_check_true)

private theorem move68754 : moveTest 68754 = true := by kernel_check_true
private theorem target68754 : target (flat 68754) = 24184 := of_decide_eq_true (by kernel_check_true)

private theorem move68755 : moveTest 68755 = true := by kernel_check_true
private theorem target68755 : target (flat 68755) = 24156 := of_decide_eq_true (by kernel_check_true)

private theorem move68756 : moveTest 68756 = true := by kernel_check_true
private theorem target68756 : target (flat 68756) = 24127 := of_decide_eq_true (by kernel_check_true)

private theorem move68757 : moveTest 68757 = true := by kernel_check_true
private theorem target68757 : target (flat 68757) = 24121 := of_decide_eq_true (by kernel_check_true)

private theorem move68758 : moveTest 68758 = true := by kernel_check_true
private theorem target68758 : target (flat 68758) = 24176 := of_decide_eq_true (by kernel_check_true)

private theorem move68759 : moveTest 68759 = true := by kernel_check_true
private theorem target68759 : target (flat 68759) = 24166 := of_decide_eq_true (by kernel_check_true)

private theorem move68760 : moveTest 68760 = true := by kernel_check_true
private theorem target68760 : target (flat 68760) = 24124 := of_decide_eq_true (by kernel_check_true)

private theorem move68761 : moveTest 68761 = true := by kernel_check_true
private theorem target68761 : target (flat 68761) = 24167 := of_decide_eq_true (by kernel_check_true)

private theorem move68762 : moveTest 68762 = true := by kernel_check_true
private theorem target68762 : target (flat 68762) = 24134 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 68747 ≤ a) (hi : a < 68763) :
    CheckedAddress a := by
  have choice : a = 68747 ∨ a = 68748 ∨ a = 68749 ∨ a = 68750 ∨ a = 68751 ∨ a = 68752 ∨ a = 68753 ∨ a = 68754 ∨ a = 68755 ∨ a = 68756 ∨ a = 68757 ∨ a = 68758 ∨ a = 68759 ∨ a = 68760 ∨ a = 68761 ∨ a = 68762 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68747]
    exact ⟨move68747, price24157⟩
  · unfold CheckedAddress
    rw [target68748]
    exact ⟨move68748, price24129⟩
  · unfold CheckedAddress
    rw [target68749]
    exact ⟨move68749, price24117⟩
  · unfold CheckedAddress
    rw [target68750]
    exact ⟨move68750, price24181⟩
  · unfold CheckedAddress
    rw [target68751]
    exact ⟨move68751, price24158⟩
  · unfold CheckedAddress
    rw [target68752]
    exact ⟨move68752, price24189⟩
  · unfold CheckedAddress
    rw [target68753]
    exact ⟨move68753, price24193⟩
  · unfold CheckedAddress
    rw [target68754]
    exact ⟨move68754, price24184⟩
  · unfold CheckedAddress
    rw [target68755]
    exact ⟨move68755, price24156⟩
  · unfold CheckedAddress
    rw [target68756]
    exact ⟨move68756, price24127⟩
  · unfold CheckedAddress
    rw [target68757]
    exact ⟨move68757, price24121⟩
  · unfold CheckedAddress
    rw [target68758]
    exact ⟨move68758, price24176⟩
  · unfold CheckedAddress
    rw [target68759]
    exact ⟨move68759, price24166⟩
  · unfold CheckedAddress
    rw [target68760]
    exact ⟨move68760, price24124⟩
  · unfold CheckedAddress
    rw [target68761]
    exact ⟨move68761, price24167⟩
  · unfold CheckedAddress
    rw [target68762]
    exact ⟨move68762, price24134⟩

end Levine.RankThreeLowCharts.Chart429
