import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45553 : moveTest 45553 = true := by kernel_check_true
private theorem target45553 : target (flat 45553) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45554 : moveTest 45554 = true := by kernel_check_true
private theorem target45554 : target (flat 45554) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45555 : moveTest 45555 = true := by kernel_check_true
private theorem target45555 : target (flat 45555) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45556 : moveTest 45556 = true := by kernel_check_true
private theorem target45556 : target (flat 45556) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45557 : moveTest 45557 = true := by kernel_check_true
private theorem target45557 : target (flat 45557) = 16621 := of_decide_eq_true (by kernel_check_true)

private theorem move45558 : moveTest 45558 = true := by kernel_check_true
private theorem target45558 : target (flat 45558) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45559 : moveTest 45559 = true := by kernel_check_true
private theorem target45559 : target (flat 45559) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45560 : moveTest 45560 = true := by kernel_check_true
private theorem target45560 : target (flat 45560) = 16639 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 45553 ≤ a) (hi : a < 45561) :
    CheckedAddress a := by
  have choice : a = 45553 ∨ a = 45554 ∨ a = 45555 ∨ a = 45556 ∨ a = 45557 ∨ a = 45558 ∨ a = 45559 ∨ a = 45560 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45553]
    exact ⟨move45553, price16631⟩
  · unfold CheckedAddress
    rw [target45554]
    exact ⟨move45554, price16632⟩
  · unfold CheckedAddress
    rw [target45555]
    exact ⟨move45555, price16630⟩
  · unfold CheckedAddress
    rw [target45556]
    exact ⟨move45556, price16622⟩
  · unfold CheckedAddress
    rw [target45557]
    exact ⟨move45557, price16621⟩
  · unfold CheckedAddress
    rw [target45558]
    exact ⟨move45558, price16640⟩
  · unfold CheckedAddress
    rw [target45559]
    exact ⟨move45559, price16640⟩
  · unfold CheckedAddress
    rw [target45560]
    exact ⟨move45560, price16639⟩

end Levine.RankThreeLowCharts.Chart219
