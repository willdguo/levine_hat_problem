import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62685 : moveTest 62685 = true := by kernel_check_true
private theorem target62685 : target (flat 62685) = 21206 := of_decide_eq_true (by kernel_check_true)

private theorem move62686 : moveTest 62686 = true := by kernel_check_true
private theorem target62686 : target (flat 62686) = 21212 := of_decide_eq_true (by kernel_check_true)

private theorem move62687 : moveTest 62687 = true := by kernel_check_true
private theorem target62687 : target (flat 62687) = 21188 := of_decide_eq_true (by kernel_check_true)

private theorem move62688 : moveTest 62688 = true := by kernel_check_true
private theorem target62688 : target (flat 62688) = 21198 := of_decide_eq_true (by kernel_check_true)

private theorem move62689 : moveTest 62689 = true := by kernel_check_true
private theorem target62689 : target (flat 62689) = 21202 := of_decide_eq_true (by kernel_check_true)

private theorem move62690 : moveTest 62690 = true := by kernel_check_true
private theorem target62690 : target (flat 62690) = 21196 := of_decide_eq_true (by kernel_check_true)

private theorem move62691 : moveTest 62691 = true := by kernel_check_true
private theorem target62691 : target (flat 62691) = 21187 := of_decide_eq_true (by kernel_check_true)

private theorem move62692 : moveTest 62692 = true := by kernel_check_true
private theorem target62692 : target (flat 62692) = 21186 := of_decide_eq_true (by kernel_check_true)

private theorem move62693 : moveTest 62693 = true := by kernel_check_true
private theorem target62693 : target (flat 62693) = 21201 := of_decide_eq_true (by kernel_check_true)

private theorem move62694 : moveTest 62694 = true := by kernel_check_true
private theorem target62694 : target (flat 62694) = 21189 := of_decide_eq_true (by kernel_check_true)

private theorem move62695 : moveTest 62695 = true := by kernel_check_true
private theorem target62695 : target (flat 62695) = 21194 := of_decide_eq_true (by kernel_check_true)

private theorem move62696 : moveTest 62696 = true := by kernel_check_true
private theorem target62696 : target (flat 62696) = 21208 := of_decide_eq_true (by kernel_check_true)

private theorem move62697 : moveTest 62697 = true := by kernel_check_true
private theorem target62697 : target (flat 62697) = 21211 := of_decide_eq_true (by kernel_check_true)

private theorem move62698 : moveTest 62698 = true := by kernel_check_true
private theorem target62698 : target (flat 62698) = 21220 := of_decide_eq_true (by kernel_check_true)

private theorem move62699 : moveTest 62699 = true := by kernel_check_true
private theorem target62699 : target (flat 62699) = 21191 := of_decide_eq_true (by kernel_check_true)

private theorem move62700 : moveTest 62700 = true := by kernel_check_true
private theorem target62700 : target (flat 62700) = 21204 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 62685 ≤ a) (hi : a < 62701) :
    CheckedAddress a := by
  have choice : a = 62685 ∨ a = 62686 ∨ a = 62687 ∨ a = 62688 ∨ a = 62689 ∨ a = 62690 ∨ a = 62691 ∨ a = 62692 ∨ a = 62693 ∨ a = 62694 ∨ a = 62695 ∨ a = 62696 ∨ a = 62697 ∨ a = 62698 ∨ a = 62699 ∨ a = 62700 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62685]
    exact ⟨move62685, price21206⟩
  · unfold CheckedAddress
    rw [target62686]
    exact ⟨move62686, price21212⟩
  · unfold CheckedAddress
    rw [target62687]
    exact ⟨move62687, price21188⟩
  · unfold CheckedAddress
    rw [target62688]
    exact ⟨move62688, price21198⟩
  · unfold CheckedAddress
    rw [target62689]
    exact ⟨move62689, price21202⟩
  · unfold CheckedAddress
    rw [target62690]
    exact ⟨move62690, price21196⟩
  · unfold CheckedAddress
    rw [target62691]
    exact ⟨move62691, price21187⟩
  · unfold CheckedAddress
    rw [target62692]
    exact ⟨move62692, price21186⟩
  · unfold CheckedAddress
    rw [target62693]
    exact ⟨move62693, price21201⟩
  · unfold CheckedAddress
    rw [target62694]
    exact ⟨move62694, price21189⟩
  · unfold CheckedAddress
    rw [target62695]
    exact ⟨move62695, price21194⟩
  · unfold CheckedAddress
    rw [target62696]
    exact ⟨move62696, price21208⟩
  · unfold CheckedAddress
    rw [target62697]
    exact ⟨move62697, price21211⟩
  · unfold CheckedAddress
    rw [target62698]
    exact ⟨move62698, price21220⟩
  · unfold CheckedAddress
    rw [target62699]
    exact ⟨move62699, price21191⟩
  · unfold CheckedAddress
    rw [target62700]
    exact ⟨move62700, price21204⟩

end Levine.RankThreeLowCharts.Chart364
