import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45473 : moveTest 45473 = true := by kernel_check_true
private theorem target45473 : target (flat 45473) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45474 : moveTest 45474 = true := by kernel_check_true
private theorem target45474 : target (flat 45474) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45475 : moveTest 45475 = true := by kernel_check_true
private theorem target45475 : target (flat 45475) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45476 : moveTest 45476 = true := by kernel_check_true
private theorem target45476 : target (flat 45476) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45477 : moveTest 45477 = true := by kernel_check_true
private theorem target45477 : target (flat 45477) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45478 : moveTest 45478 = true := by kernel_check_true
private theorem target45478 : target (flat 45478) = 16625 := of_decide_eq_true (by kernel_check_true)

private theorem move45479 : moveTest 45479 = true := by kernel_check_true
private theorem target45479 : target (flat 45479) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45480 : moveTest 45480 = true := by kernel_check_true
private theorem target45480 : target (flat 45480) = 16643 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 45473 ≤ a) (hi : a < 45481) :
    CheckedAddress a := by
  have choice : a = 45473 ∨ a = 45474 ∨ a = 45475 ∨ a = 45476 ∨ a = 45477 ∨ a = 45478 ∨ a = 45479 ∨ a = 45480 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45473]
    exact ⟨move45473, price16634⟩
  · unfold CheckedAddress
    rw [target45474]
    exact ⟨move45474, price16635⟩
  · unfold CheckedAddress
    rw [target45475]
    exact ⟨move45475, price16635⟩
  · unfold CheckedAddress
    rw [target45476]
    exact ⟨move45476, price16634⟩
  · unfold CheckedAddress
    rw [target45477]
    exact ⟨move45477, price16625⟩
  · unfold CheckedAddress
    rw [target45478]
    exact ⟨move45478, price16625⟩
  · unfold CheckedAddress
    rw [target45479]
    exact ⟨move45479, price16643⟩
  · unfold CheckedAddress
    rw [target45480]
    exact ⟨move45480, price16643⟩

end Levine.RankThreeLowCharts.Chart219
