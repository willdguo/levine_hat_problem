import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45593 : moveTest 45593 = true := by kernel_check_true
private theorem target45593 : target (flat 45593) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45594 : moveTest 45594 = true := by kernel_check_true
private theorem target45594 : target (flat 45594) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45595 : moveTest 45595 = true := by kernel_check_true
private theorem target45595 : target (flat 45595) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45596 : moveTest 45596 = true := by kernel_check_true
private theorem target45596 : target (flat 45596) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45597 : moveTest 45597 = true := by kernel_check_true
private theorem target45597 : target (flat 45597) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45598 : moveTest 45598 = true := by kernel_check_true
private theorem target45598 : target (flat 45598) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45599 : moveTest 45599 = true := by kernel_check_true
private theorem target45599 : target (flat 45599) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45600 : moveTest 45600 = true := by kernel_check_true
private theorem target45600 : target (flat 45600) = 16630 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 45593 ≤ a) (hi : a < 45601) :
    CheckedAddress a := by
  have choice : a = 45593 ∨ a = 45594 ∨ a = 45595 ∨ a = 45596 ∨ a = 45597 ∨ a = 45598 ∨ a = 45599 ∨ a = 45600 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45593]
    exact ⟨move45593, price16637⟩
  · unfold CheckedAddress
    rw [target45594]
    exact ⟨move45594, price16617⟩
  · unfold CheckedAddress
    rw [target45595]
    exact ⟨move45595, price16617⟩
  · unfold CheckedAddress
    rw [target45596]
    exact ⟨move45596, price16627⟩
  · unfold CheckedAddress
    rw [target45597]
    exact ⟨move45597, price16627⟩
  · unfold CheckedAddress
    rw [target45598]
    exact ⟨move45598, price16627⟩
  · unfold CheckedAddress
    rw [target45599]
    exact ⟨move45599, price16627⟩
  · unfold CheckedAddress
    rw [target45600]
    exact ⟨move45600, price16630⟩

end Levine.RankThreeLowCharts.Chart219
