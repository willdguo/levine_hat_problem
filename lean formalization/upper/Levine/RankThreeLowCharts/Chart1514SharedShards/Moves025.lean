import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115795 : moveTest 115795 = true := by kernel_check_true
private theorem target115795 : target (flat 115795) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115796 : moveTest 115796 = true := by kernel_check_true
private theorem target115796 : target (flat 115796) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115797 : moveTest 115797 = true := by kernel_check_true
private theorem target115797 : target (flat 115797) = 50447 := of_decide_eq_true (by kernel_check_true)

private theorem move115798 : moveTest 115798 = true := by kernel_check_true
private theorem target115798 : target (flat 115798) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115799 : moveTest 115799 = true := by kernel_check_true
private theorem target115799 : target (flat 115799) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115800 : moveTest 115800 = true := by kernel_check_true
private theorem target115800 : target (flat 115800) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115801 : moveTest 115801 = true := by kernel_check_true
private theorem target115801 : target (flat 115801) = 50463 := of_decide_eq_true (by kernel_check_true)

private theorem move115802 : moveTest 115802 = true := by kernel_check_true
private theorem target115802 : target (flat 115802) = 50467 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 115795 ≤ a) (hi : a < 115803) :
    CheckedAddress a := by
  have choice : a = 115795 ∨ a = 115796 ∨ a = 115797 ∨ a = 115798 ∨ a = 115799 ∨ a = 115800 ∨ a = 115801 ∨ a = 115802 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115795]
    exact ⟨move115795, price50477⟩
  · unfold CheckedAddress
    rw [target115796]
    exact ⟨move115796, price50476⟩
  · unfold CheckedAddress
    rw [target115797]
    exact ⟨move115797, price50447⟩
  · unfold CheckedAddress
    rw [target115798]
    exact ⟨move115798, price50471⟩
  · unfold CheckedAddress
    rw [target115799]
    exact ⟨move115799, price50471⟩
  · unfold CheckedAddress
    rw [target115800]
    exact ⟨move115800, price50471⟩
  · unfold CheckedAddress
    rw [target115801]
    exact ⟨move115801, price50463⟩
  · unfold CheckedAddress
    rw [target115802]
    exact ⟨move115802, price50467⟩

end Levine.RankThreeLowCharts.Chart1514
