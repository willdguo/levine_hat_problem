import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49685 : moveTest 49685 = true := by kernel_check_true
private theorem target49685 : target (flat 49685) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49686 : moveTest 49686 = true := by kernel_check_true
private theorem target49686 : target (flat 49686) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49687 : moveTest 49687 = true := by kernel_check_true
private theorem target49687 : target (flat 49687) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49688 : moveTest 49688 = true := by kernel_check_true
private theorem target49688 : target (flat 49688) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49689 : moveTest 49689 = true := by kernel_check_true
private theorem target49689 : target (flat 49689) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49690 : moveTest 49690 = true := by kernel_check_true
private theorem target49690 : target (flat 49690) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49691 : moveTest 49691 = true := by kernel_check_true
private theorem target49691 : target (flat 49691) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49692 : moveTest 49692 = true := by kernel_check_true
private theorem target49692 : target (flat 49692) = 17085 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 49685 ≤ a) (hi : a < 49693) :
    CheckedAddress a := by
  have choice : a = 49685 ∨ a = 49686 ∨ a = 49687 ∨ a = 49688 ∨ a = 49689 ∨ a = 49690 ∨ a = 49691 ∨ a = 49692 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49685]
    exact ⟨move49685, price17088⟩
  · unfold CheckedAddress
    rw [target49686]
    exact ⟨move49686, price17085⟩
  · unfold CheckedAddress
    rw [target49687]
    exact ⟨move49687, price17085⟩
  · unfold CheckedAddress
    rw [target49688]
    exact ⟨move49688, price17088⟩
  · unfold CheckedAddress
    rw [target49689]
    exact ⟨move49689, price17088⟩
  · unfold CheckedAddress
    rw [target49690]
    exact ⟨move49690, price17085⟩
  · unfold CheckedAddress
    rw [target49691]
    exact ⟨move49691, price17088⟩
  · unfold CheckedAddress
    rw [target49692]
    exact ⟨move49692, price17085⟩

end Levine.RankThreeLowCharts.Chart242
