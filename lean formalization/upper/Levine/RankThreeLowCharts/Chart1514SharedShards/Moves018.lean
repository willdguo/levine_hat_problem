import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115739 : moveTest 115739 = true := by kernel_check_true
private theorem target115739 : target (flat 115739) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115740 : moveTest 115740 = true := by kernel_check_true
private theorem target115740 : target (flat 115740) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115741 : moveTest 115741 = true := by kernel_check_true
private theorem target115741 : target (flat 115741) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115742 : moveTest 115742 = true := by kernel_check_true
private theorem target115742 : target (flat 115742) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115743 : moveTest 115743 = true := by kernel_check_true
private theorem target115743 : target (flat 115743) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115744 : moveTest 115744 = true := by kernel_check_true
private theorem target115744 : target (flat 115744) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115745 : moveTest 115745 = true := by kernel_check_true
private theorem target115745 : target (flat 115745) = 50457 := of_decide_eq_true (by kernel_check_true)

private theorem move115746 : moveTest 115746 = true := by kernel_check_true
private theorem target115746 : target (flat 115746) = 50456 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 115739 ≤ a) (hi : a < 115747) :
    CheckedAddress a := by
  have choice : a = 115739 ∨ a = 115740 ∨ a = 115741 ∨ a = 115742 ∨ a = 115743 ∨ a = 115744 ∨ a = 115745 ∨ a = 115746 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115739]
    exact ⟨move115739, price50474⟩
  · unfold CheckedAddress
    rw [target115740]
    exact ⟨move115740, price50475⟩
  · unfold CheckedAddress
    rw [target115741]
    exact ⟨move115741, price50474⟩
  · unfold CheckedAddress
    rw [target115742]
    exact ⟨move115742, price50475⟩
  · unfold CheckedAddress
    rw [target115743]
    exact ⟨move115743, price50474⟩
  · unfold CheckedAddress
    rw [target115744]
    exact ⟨move115744, price50475⟩
  · unfold CheckedAddress
    rw [target115745]
    exact ⟨move115745, price50457⟩
  · unfold CheckedAddress
    rw [target115746]
    exact ⟨move115746, price50456⟩

end Levine.RankThreeLowCharts.Chart1514
