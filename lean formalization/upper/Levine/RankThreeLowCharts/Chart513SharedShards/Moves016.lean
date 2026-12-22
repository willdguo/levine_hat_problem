import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80608 : moveTest 80608 = true := by kernel_check_true
private theorem target80608 : target (flat 80608) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80609 : moveTest 80609 = true := by kernel_check_true
private theorem target80609 : target (flat 80609) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80610 : moveTest 80610 = true := by kernel_check_true
private theorem target80610 : target (flat 80610) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80611 : moveTest 80611 = true := by kernel_check_true
private theorem target80611 : target (flat 80611) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80612 : moveTest 80612 = true := by kernel_check_true
private theorem target80612 : target (flat 80612) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80613 : moveTest 80613 = true := by kernel_check_true
private theorem target80613 : target (flat 80613) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80614 : moveTest 80614 = true := by kernel_check_true
private theorem target80614 : target (flat 80614) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80615 : moveTest 80615 = true := by kernel_check_true
private theorem target80615 : target (flat 80615) = 30831 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 80608 ≤ a) (hi : a < 80616) :
    CheckedAddress a := by
  have choice : a = 80608 ∨ a = 80609 ∨ a = 80610 ∨ a = 80611 ∨ a = 80612 ∨ a = 80613 ∨ a = 80614 ∨ a = 80615 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80608]
    exact ⟨move80608, price30829⟩
  · unfold CheckedAddress
    rw [target80609]
    exact ⟨move80609, price30822⟩
  · unfold CheckedAddress
    rw [target80610]
    exact ⟨move80610, price30829⟩
  · unfold CheckedAddress
    rw [target80611]
    exact ⟨move80611, price30828⟩
  · unfold CheckedAddress
    rw [target80612]
    exact ⟨move80612, price30827⟩
  · unfold CheckedAddress
    rw [target80613]
    exact ⟨move80613, price30821⟩
  · unfold CheckedAddress
    rw [target80614]
    exact ⟨move80614, price30832⟩
  · unfold CheckedAddress
    rw [target80615]
    exact ⟨move80615, price30831⟩

end Levine.RankThreeLowCharts.Chart513
