import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80592 : moveTest 80592 = true := by kernel_check_true
private theorem target80592 : target (flat 80592) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80593 : moveTest 80593 = true := by kernel_check_true
private theorem target80593 : target (flat 80593) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80594 : moveTest 80594 = true := by kernel_check_true
private theorem target80594 : target (flat 80594) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80595 : moveTest 80595 = true := by kernel_check_true
private theorem target80595 : target (flat 80595) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80596 : moveTest 80596 = true := by kernel_check_true
private theorem target80596 : target (flat 80596) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80597 : moveTest 80597 = true := by kernel_check_true
private theorem target80597 : target (flat 80597) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80598 : moveTest 80598 = true := by kernel_check_true
private theorem target80598 : target (flat 80598) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80599 : moveTest 80599 = true := by kernel_check_true
private theorem target80599 : target (flat 80599) = 30828 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 80592 ≤ a) (hi : a < 80600) :
    CheckedAddress a := by
  have choice : a = 80592 ∨ a = 80593 ∨ a = 80594 ∨ a = 80595 ∨ a = 80596 ∨ a = 80597 ∨ a = 80598 ∨ a = 80599 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80592]
    exact ⟨move80592, price30831⟩
  · unfold CheckedAddress
    rw [target80593]
    exact ⟨move80593, price30828⟩
  · unfold CheckedAddress
    rw [target80594]
    exact ⟨move80594, price30820⟩
  · unfold CheckedAddress
    rw [target80595]
    exact ⟨move80595, price30830⟩
  · unfold CheckedAddress
    rw [target80596]
    exact ⟨move80596, price30824⟩
  · unfold CheckedAddress
    rw [target80597]
    exact ⟨move80597, price30822⟩
  · unfold CheckedAddress
    rw [target80598]
    exact ⟨move80598, price30829⟩
  · unfold CheckedAddress
    rw [target80599]
    exact ⟨move80599, price30828⟩

end Levine.RankThreeLowCharts.Chart513
