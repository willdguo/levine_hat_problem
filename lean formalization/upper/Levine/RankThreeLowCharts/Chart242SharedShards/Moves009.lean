import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49757 : moveTest 49757 = true := by kernel_check_true
private theorem target49757 : target (flat 49757) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49758 : moveTest 49758 = true := by kernel_check_true
private theorem target49758 : target (flat 49758) = 17084 := of_decide_eq_true (by kernel_check_true)

private theorem move49759 : moveTest 49759 = true := by kernel_check_true
private theorem target49759 : target (flat 49759) = 17082 := of_decide_eq_true (by kernel_check_true)

private theorem move49760 : moveTest 49760 = true := by kernel_check_true
private theorem target49760 : target (flat 49760) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49761 : moveTest 49761 = true := by kernel_check_true
private theorem target49761 : target (flat 49761) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49762 : moveTest 49762 = true := by kernel_check_true
private theorem target49762 : target (flat 49762) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49763 : moveTest 49763 = true := by kernel_check_true
private theorem target49763 : target (flat 49763) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49764 : moveTest 49764 = true := by kernel_check_true
private theorem target49764 : target (flat 49764) = 17097 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 49757 ≤ a) (hi : a < 49765) :
    CheckedAddress a := by
  have choice : a = 49757 ∨ a = 49758 ∨ a = 49759 ∨ a = 49760 ∨ a = 49761 ∨ a = 49762 ∨ a = 49763 ∨ a = 49764 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49757]
    exact ⟨move49757, price17095⟩
  · unfold CheckedAddress
    rw [target49758]
    exact ⟨move49758, price17084⟩
  · unfold CheckedAddress
    rw [target49759]
    exact ⟨move49759, price17082⟩
  · unfold CheckedAddress
    rw [target49760]
    exact ⟨move49760, price17097⟩
  · unfold CheckedAddress
    rw [target49761]
    exact ⟨move49761, price17097⟩
  · unfold CheckedAddress
    rw [target49762]
    exact ⟨move49762, price17088⟩
  · unfold CheckedAddress
    rw [target49763]
    exact ⟨move49763, price17089⟩
  · unfold CheckedAddress
    rw [target49764]
    exact ⟨move49764, price17097⟩

end Levine.RankThreeLowCharts.Chart242
