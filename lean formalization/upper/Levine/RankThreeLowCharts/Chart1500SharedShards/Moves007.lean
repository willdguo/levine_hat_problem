import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115553 : moveTest 115553 = true := by kernel_check_true
private theorem target115553 : target (flat 115553) = 50409 := of_decide_eq_true (by kernel_check_true)

private theorem move115554 : moveTest 115554 = true := by kernel_check_true
private theorem target115554 : target (flat 115554) = 50405 := of_decide_eq_true (by kernel_check_true)

private theorem move115555 : moveTest 115555 = true := by kernel_check_true
private theorem target115555 : target (flat 115555) = 50406 := of_decide_eq_true (by kernel_check_true)

private theorem move115556 : moveTest 115556 = true := by kernel_check_true
private theorem target115556 : target (flat 115556) = 50408 := of_decide_eq_true (by kernel_check_true)

private theorem move115557 : moveTest 115557 = true := by kernel_check_true
private theorem target115557 : target (flat 115557) = 50401 := of_decide_eq_true (by kernel_check_true)

private theorem move115558 : moveTest 115558 = true := by kernel_check_true
private theorem target115558 : target (flat 115558) = 50426 := of_decide_eq_true (by kernel_check_true)

private theorem move115559 : moveTest 115559 = true := by kernel_check_true
private theorem target115559 : target (flat 115559) = 50424 := of_decide_eq_true (by kernel_check_true)

private theorem move115560 : moveTest 115560 = true := by kernel_check_true
private theorem target115560 : target (flat 115560) = 50399 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 115553 ≤ a) (hi : a < 115561) :
    CheckedAddress a := by
  have choice : a = 115553 ∨ a = 115554 ∨ a = 115555 ∨ a = 115556 ∨ a = 115557 ∨ a = 115558 ∨ a = 115559 ∨ a = 115560 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115553]
    exact ⟨move115553, price50409⟩
  · unfold CheckedAddress
    rw [target115554]
    exact ⟨move115554, price50405⟩
  · unfold CheckedAddress
    rw [target115555]
    exact ⟨move115555, price50406⟩
  · unfold CheckedAddress
    rw [target115556]
    exact ⟨move115556, price50408⟩
  · unfold CheckedAddress
    rw [target115557]
    exact ⟨move115557, price50401⟩
  · unfold CheckedAddress
    rw [target115558]
    exact ⟨move115558, price50426⟩
  · unfold CheckedAddress
    rw [target115559]
    exact ⟨move115559, price50424⟩
  · unfold CheckedAddress
    rw [target115560]
    exact ⟨move115560, price50399⟩

end Levine.RankThreeLowCharts.Chart1500
