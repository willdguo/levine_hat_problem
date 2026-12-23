import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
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

private theorem move49773 : moveTest 49773 = true := by kernel_check_true
private theorem target49773 : target (flat 49773) = 17080 := of_decide_eq_true (by kernel_check_true)

private theorem move49774 : moveTest 49774 = true := by kernel_check_true
private theorem target49774 : target (flat 49774) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49775 : moveTest 49775 = true := by kernel_check_true
private theorem target49775 : target (flat 49775) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49776 : moveTest 49776 = true := by kernel_check_true
private theorem target49776 : target (flat 49776) = 17091 := of_decide_eq_true (by kernel_check_true)

private theorem move49777 : moveTest 49777 = true := by kernel_check_true
private theorem target49777 : target (flat 49777) = 17093 := of_decide_eq_true (by kernel_check_true)

private theorem move49778 : moveTest 49778 = true := by kernel_check_true
private theorem target49778 : target (flat 49778) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49779 : moveTest 49779 = true := by kernel_check_true
private theorem target49779 : target (flat 49779) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49780 : moveTest 49780 = true := by kernel_check_true
private theorem target49780 : target (flat 49780) = 17085 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 49773 ≤ a) (hi : a < 49781) :
    CheckedAddress a := by
  have choice : a = 49773 ∨ a = 49774 ∨ a = 49775 ∨ a = 49776 ∨ a = 49777 ∨ a = 49778 ∨ a = 49779 ∨ a = 49780 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49773]
    exact ⟨move49773, price17080⟩
  · unfold CheckedAddress
    rw [target49774]
    exact ⟨move49774, price17089⟩
  · unfold CheckedAddress
    rw [target49775]
    exact ⟨move49775, price17089⟩
  · unfold CheckedAddress
    rw [target49776]
    exact ⟨move49776, price17091⟩
  · unfold CheckedAddress
    rw [target49777]
    exact ⟨move49777, price17093⟩
  · unfold CheckedAddress
    rw [target49778]
    exact ⟨move49778, price17085⟩
  · unfold CheckedAddress
    rw [target49779]
    exact ⟨move49779, price17086⟩
  · unfold CheckedAddress
    rw [target49780]
    exact ⟨move49780, price17085⟩

end Levine.RankThreeLowCharts.Chart242
