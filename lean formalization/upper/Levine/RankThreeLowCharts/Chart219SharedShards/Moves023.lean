import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45577 : moveTest 45577 = true := by kernel_check_true
private theorem target45577 : target (flat 45577) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45578 : moveTest 45578 = true := by kernel_check_true
private theorem target45578 : target (flat 45578) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45579 : moveTest 45579 = true := by kernel_check_true
private theorem target45579 : target (flat 45579) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45580 : moveTest 45580 = true := by kernel_check_true
private theorem target45580 : target (flat 45580) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45581 : moveTest 45581 = true := by kernel_check_true
private theorem target45581 : target (flat 45581) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45582 : moveTest 45582 = true := by kernel_check_true
private theorem target45582 : target (flat 45582) = 16621 := of_decide_eq_true (by kernel_check_true)

private theorem move45583 : moveTest 45583 = true := by kernel_check_true
private theorem target45583 : target (flat 45583) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45584 : moveTest 45584 = true := by kernel_check_true
private theorem target45584 : target (flat 45584) = 16639 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 45577 ≤ a) (hi : a < 45585) :
    CheckedAddress a := by
  have choice : a = 45577 ∨ a = 45578 ∨ a = 45579 ∨ a = 45580 ∨ a = 45581 ∨ a = 45582 ∨ a = 45583 ∨ a = 45584 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45577]
    exact ⟨move45577, price16637⟩
  · unfold CheckedAddress
    rw [target45578]
    exact ⟨move45578, price16637⟩
  · unfold CheckedAddress
    rw [target45579]
    exact ⟨move45579, price16638⟩
  · unfold CheckedAddress
    rw [target45580]
    exact ⟨move45580, price16638⟩
  · unfold CheckedAddress
    rw [target45581]
    exact ⟨move45581, price16631⟩
  · unfold CheckedAddress
    rw [target45582]
    exact ⟨move45582, price16621⟩
  · unfold CheckedAddress
    rw [target45583]
    exact ⟨move45583, price16622⟩
  · unfold CheckedAddress
    rw [target45584]
    exact ⟨move45584, price16639⟩

end Levine.RankThreeLowCharts.Chart219
