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

private theorem move45417 : moveTest 45417 = true := by kernel_check_true
private theorem target45417 : target (flat 45417) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45418 : moveTest 45418 = true := by kernel_check_true
private theorem target45418 : target (flat 45418) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45419 : moveTest 45419 = true := by kernel_check_true
private theorem target45419 : target (flat 45419) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45420 : moveTest 45420 = true := by kernel_check_true
private theorem target45420 : target (flat 45420) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45421 : moveTest 45421 = true := by kernel_check_true
private theorem target45421 : target (flat 45421) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45422 : moveTest 45422 = true := by kernel_check_true
private theorem target45422 : target (flat 45422) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45423 : moveTest 45423 = true := by kernel_check_true
private theorem target45423 : target (flat 45423) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45424 : moveTest 45424 = true := by kernel_check_true
private theorem target45424 : target (flat 45424) = 16643 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 45417 ≤ a) (hi : a < 45425) :
    CheckedAddress a := by
  have choice : a = 45417 ∨ a = 45418 ∨ a = 45419 ∨ a = 45420 ∨ a = 45421 ∨ a = 45422 ∨ a = 45423 ∨ a = 45424 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45417]
    exact ⟨move45417, price16642⟩
  · unfold CheckedAddress
    rw [target45418]
    exact ⟨move45418, price16642⟩
  · unfold CheckedAddress
    rw [target45419]
    exact ⟨move45419, price16635⟩
  · unfold CheckedAddress
    rw [target45420]
    exact ⟨move45420, price16634⟩
  · unfold CheckedAddress
    rw [target45421]
    exact ⟨move45421, price16625⟩
  · unfold CheckedAddress
    rw [target45422]
    exact ⟨move45422, price16625⟩
  · unfold CheckedAddress
    rw [target45423]
    exact ⟨move45423, price16643⟩
  · unfold CheckedAddress
    rw [target45424]
    exact ⟨move45424, price16643⟩

end Levine.RankThreeLowCharts.Chart219
