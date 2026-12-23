import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49813 : moveTest 49813 = true := by kernel_check_true
private theorem target49813 : target (flat 49813) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49814 : moveTest 49814 = true := by kernel_check_true
private theorem target49814 : target (flat 49814) = 17083 := of_decide_eq_true (by kernel_check_true)

private theorem move49815 : moveTest 49815 = true := by kernel_check_true
private theorem target49815 : target (flat 49815) = 17081 := of_decide_eq_true (by kernel_check_true)

private theorem move49816 : moveTest 49816 = true := by kernel_check_true
private theorem target49816 : target (flat 49816) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49817 : moveTest 49817 = true := by kernel_check_true
private theorem target49817 : target (flat 49817) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49818 : moveTest 49818 = true := by kernel_check_true
private theorem target49818 : target (flat 49818) = 17084 := of_decide_eq_true (by kernel_check_true)

private theorem move49819 : moveTest 49819 = true := by kernel_check_true
private theorem target49819 : target (flat 49819) = 17093 := of_decide_eq_true (by kernel_check_true)

private theorem move49820 : moveTest 49820 = true := by kernel_check_true
private theorem target49820 : target (flat 49820) = 17091 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 49813 ≤ a) (hi : a < 49821) :
    CheckedAddress a := by
  have choice : a = 49813 ∨ a = 49814 ∨ a = 49815 ∨ a = 49816 ∨ a = 49817 ∨ a = 49818 ∨ a = 49819 ∨ a = 49820 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49813]
    exact ⟨move49813, price17086⟩
  · unfold CheckedAddress
    rw [target49814]
    exact ⟨move49814, price17083⟩
  · unfold CheckedAddress
    rw [target49815]
    exact ⟨move49815, price17081⟩
  · unfold CheckedAddress
    rw [target49816]
    exact ⟨move49816, price17090⟩
  · unfold CheckedAddress
    rw [target49817]
    exact ⟨move49817, price17088⟩
  · unfold CheckedAddress
    rw [target49818]
    exact ⟨move49818, price17084⟩
  · unfold CheckedAddress
    rw [target49819]
    exact ⟨move49819, price17093⟩
  · unfold CheckedAddress
    rw [target49820]
    exact ⟨move49820, price17091⟩

end Levine.RankThreeLowCharts.Chart242
