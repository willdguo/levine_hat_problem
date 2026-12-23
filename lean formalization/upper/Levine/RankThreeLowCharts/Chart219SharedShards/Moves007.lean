import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45449 : moveTest 45449 = true := by kernel_check_true
private theorem target45449 : target (flat 45449) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45450 : moveTest 45450 = true := by kernel_check_true
private theorem target45450 : target (flat 45450) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45451 : moveTest 45451 = true := by kernel_check_true
private theorem target45451 : target (flat 45451) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45452 : moveTest 45452 = true := by kernel_check_true
private theorem target45452 : target (flat 45452) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45453 : moveTest 45453 = true := by kernel_check_true
private theorem target45453 : target (flat 45453) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45454 : moveTest 45454 = true := by kernel_check_true
private theorem target45454 : target (flat 45454) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45455 : moveTest 45455 = true := by kernel_check_true
private theorem target45455 : target (flat 45455) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45456 : moveTest 45456 = true := by kernel_check_true
private theorem target45456 : target (flat 45456) = 16643 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 45449 ≤ a) (hi : a < 45457) :
    CheckedAddress a := by
  have choice : a = 45449 ∨ a = 45450 ∨ a = 45451 ∨ a = 45452 ∨ a = 45453 ∨ a = 45454 ∨ a = 45455 ∨ a = 45456 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45449]
    exact ⟨move45449, price16642⟩
  · unfold CheckedAddress
    rw [target45450]
    exact ⟨move45450, price16642⟩
  · unfold CheckedAddress
    rw [target45451]
    exact ⟨move45451, price16635⟩
  · unfold CheckedAddress
    rw [target45452]
    exact ⟨move45452, price16634⟩
  · unfold CheckedAddress
    rw [target45453]
    exact ⟨move45453, price16625⟩
  · unfold CheckedAddress
    rw [target45454]
    exact ⟨move45454, price16625⟩
  · unfold CheckedAddress
    rw [target45455]
    exact ⟨move45455, price16643⟩
  · unfold CheckedAddress
    rw [target45456]
    exact ⟨move45456, price16643⟩

end Levine.RankThreeLowCharts.Chart219
