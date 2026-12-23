import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62749 : moveTest 62749 = true := by kernel_check_true
private theorem target62749 : target (flat 62749) = 21231 := of_decide_eq_true (by kernel_check_true)

private theorem move62750 : moveTest 62750 = true := by kernel_check_true
private theorem target62750 : target (flat 62750) = 21236 := of_decide_eq_true (by kernel_check_true)

private theorem move62751 : moveTest 62751 = true := by kernel_check_true
private theorem target62751 : target (flat 62751) = 21234 := of_decide_eq_true (by kernel_check_true)

private theorem move62752 : moveTest 62752 = true := by kernel_check_true
private theorem target62752 : target (flat 62752) = 21242 := of_decide_eq_true (by kernel_check_true)

private theorem move62753 : moveTest 62753 = true := by kernel_check_true
private theorem target62753 : target (flat 62753) = 21223 := of_decide_eq_true (by kernel_check_true)

private theorem move62754 : moveTest 62754 = true := by kernel_check_true
private theorem target62754 : target (flat 62754) = 21195 := of_decide_eq_true (by kernel_check_true)

private theorem move62755 : moveTest 62755 = true := by kernel_check_true
private theorem target62755 : target (flat 62755) = 21201 := of_decide_eq_true (by kernel_check_true)

private theorem move62756 : moveTest 62756 = true := by kernel_check_true
private theorem target62756 : target (flat 62756) = 21198 := of_decide_eq_true (by kernel_check_true)

private theorem move62757 : moveTest 62757 = true := by kernel_check_true
private theorem target62757 : target (flat 62757) = 21216 := of_decide_eq_true (by kernel_check_true)

private theorem move62758 : moveTest 62758 = true := by kernel_check_true
private theorem target62758 : target (flat 62758) = 21223 := of_decide_eq_true (by kernel_check_true)

private theorem move62759 : moveTest 62759 = true := by kernel_check_true
private theorem target62759 : target (flat 62759) = 21195 := of_decide_eq_true (by kernel_check_true)

private theorem move62760 : moveTest 62760 = true := by kernel_check_true
private theorem target62760 : target (flat 62760) = 21201 := of_decide_eq_true (by kernel_check_true)

private theorem move62761 : moveTest 62761 = true := by kernel_check_true
private theorem target62761 : target (flat 62761) = 21198 := of_decide_eq_true (by kernel_check_true)

private theorem move62762 : moveTest 62762 = true := by kernel_check_true
private theorem target62762 : target (flat 62762) = 21216 := of_decide_eq_true (by kernel_check_true)

private theorem move62763 : moveTest 62763 = true := by kernel_check_true
private theorem target62763 : target (flat 62763) = 21224 := of_decide_eq_true (by kernel_check_true)

private theorem move62764 : moveTest 62764 = true := by kernel_check_true
private theorem target62764 : target (flat 62764) = 21205 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 62749 ≤ a) (hi : a < 62765) :
    CheckedAddress a := by
  have choice : a = 62749 ∨ a = 62750 ∨ a = 62751 ∨ a = 62752 ∨ a = 62753 ∨ a = 62754 ∨ a = 62755 ∨ a = 62756 ∨ a = 62757 ∨ a = 62758 ∨ a = 62759 ∨ a = 62760 ∨ a = 62761 ∨ a = 62762 ∨ a = 62763 ∨ a = 62764 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62749]
    exact ⟨move62749, price21231⟩
  · unfold CheckedAddress
    rw [target62750]
    exact ⟨move62750, price21236⟩
  · unfold CheckedAddress
    rw [target62751]
    exact ⟨move62751, price21234⟩
  · unfold CheckedAddress
    rw [target62752]
    exact ⟨move62752, price21242⟩
  · unfold CheckedAddress
    rw [target62753]
    exact ⟨move62753, price21223⟩
  · unfold CheckedAddress
    rw [target62754]
    exact ⟨move62754, price21195⟩
  · unfold CheckedAddress
    rw [target62755]
    exact ⟨move62755, price21201⟩
  · unfold CheckedAddress
    rw [target62756]
    exact ⟨move62756, price21198⟩
  · unfold CheckedAddress
    rw [target62757]
    exact ⟨move62757, price21216⟩
  · unfold CheckedAddress
    rw [target62758]
    exact ⟨move62758, price21223⟩
  · unfold CheckedAddress
    rw [target62759]
    exact ⟨move62759, price21195⟩
  · unfold CheckedAddress
    rw [target62760]
    exact ⟨move62760, price21201⟩
  · unfold CheckedAddress
    rw [target62761]
    exact ⟨move62761, price21198⟩
  · unfold CheckedAddress
    rw [target62762]
    exact ⟨move62762, price21216⟩
  · unfold CheckedAddress
    rw [target62763]
    exact ⟨move62763, price21224⟩
  · unfold CheckedAddress
    rw [target62764]
    exact ⟨move62764, price21205⟩

end Levine.RankThreeLowCharts.Chart364
