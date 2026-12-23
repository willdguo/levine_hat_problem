import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49749 : moveTest 49749 = true := by kernel_check_true
private theorem target49749 : target (flat 49749) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49750 : moveTest 49750 = true := by kernel_check_true
private theorem target49750 : target (flat 49750) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49751 : moveTest 49751 = true := by kernel_check_true
private theorem target49751 : target (flat 49751) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49752 : moveTest 49752 = true := by kernel_check_true
private theorem target49752 : target (flat 49752) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49753 : moveTest 49753 = true := by kernel_check_true
private theorem target49753 : target (flat 49753) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49754 : moveTest 49754 = true := by kernel_check_true
private theorem target49754 : target (flat 49754) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49755 : moveTest 49755 = true := by kernel_check_true
private theorem target49755 : target (flat 49755) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49756 : moveTest 49756 = true := by kernel_check_true
private theorem target49756 : target (flat 49756) = 17085 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 49749 ≤ a) (hi : a < 49757) :
    CheckedAddress a := by
  have choice : a = 49749 ∨ a = 49750 ∨ a = 49751 ∨ a = 49752 ∨ a = 49753 ∨ a = 49754 ∨ a = 49755 ∨ a = 49756 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49749]
    exact ⟨move49749, price17086⟩
  · unfold CheckedAddress
    rw [target49750]
    exact ⟨move49750, price17097⟩
  · unfold CheckedAddress
    rw [target49751]
    exact ⟨move49751, price17095⟩
  · unfold CheckedAddress
    rw [target49752]
    exact ⟨move49752, price17088⟩
  · unfold CheckedAddress
    rw [target49753]
    exact ⟨move49753, price17085⟩
  · unfold CheckedAddress
    rw [target49754]
    exact ⟨move49754, price17095⟩
  · unfold CheckedAddress
    rw [target49755]
    exact ⟨move49755, price17088⟩
  · unfold CheckedAddress
    rw [target49756]
    exact ⟨move49756, price17085⟩

end Levine.RankThreeLowCharts.Chart242
