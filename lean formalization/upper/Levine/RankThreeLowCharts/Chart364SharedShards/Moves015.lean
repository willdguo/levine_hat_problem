import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62765 : moveTest 62765 = true := by kernel_check_true
private theorem target62765 : target (flat 62765) = 21211 := of_decide_eq_true (by kernel_check_true)

private theorem move62766 : moveTest 62766 = true := by kernel_check_true
private theorem target62766 : target (flat 62766) = 21208 := of_decide_eq_true (by kernel_check_true)

private theorem move62767 : moveTest 62767 = true := by kernel_check_true
private theorem target62767 : target (flat 62767) = 21220 := of_decide_eq_true (by kernel_check_true)

private theorem move62768 : moveTest 62768 = true := by kernel_check_true
private theorem target62768 : target (flat 62768) = 21224 := of_decide_eq_true (by kernel_check_true)

private theorem move62769 : moveTest 62769 = true := by kernel_check_true
private theorem target62769 : target (flat 62769) = 21205 := of_decide_eq_true (by kernel_check_true)

private theorem move62770 : moveTest 62770 = true := by kernel_check_true
private theorem target62770 : target (flat 62770) = 21211 := of_decide_eq_true (by kernel_check_true)

private theorem move62771 : moveTest 62771 = true := by kernel_check_true
private theorem target62771 : target (flat 62771) = 21208 := of_decide_eq_true (by kernel_check_true)

private theorem move62772 : moveTest 62772 = true := by kernel_check_true
private theorem target62772 : target (flat 62772) = 21220 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 62765 ≤ a) (hi : a < 62773) :
    CheckedAddress a := by
  have choice : a = 62765 ∨ a = 62766 ∨ a = 62767 ∨ a = 62768 ∨ a = 62769 ∨ a = 62770 ∨ a = 62771 ∨ a = 62772 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62765]
    exact ⟨move62765, price21211⟩
  · unfold CheckedAddress
    rw [target62766]
    exact ⟨move62766, price21208⟩
  · unfold CheckedAddress
    rw [target62767]
    exact ⟨move62767, price21220⟩
  · unfold CheckedAddress
    rw [target62768]
    exact ⟨move62768, price21224⟩
  · unfold CheckedAddress
    rw [target62769]
    exact ⟨move62769, price21205⟩
  · unfold CheckedAddress
    rw [target62770]
    exact ⟨move62770, price21211⟩
  · unfold CheckedAddress
    rw [target62771]
    exact ⟨move62771, price21208⟩
  · unfold CheckedAddress
    rw [target62772]
    exact ⟨move62772, price21220⟩

end Levine.RankThreeLowCharts.Chart364
