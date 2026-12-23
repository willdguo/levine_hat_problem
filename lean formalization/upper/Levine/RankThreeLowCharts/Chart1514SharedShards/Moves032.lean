import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115851 : moveTest 115851 = true := by kernel_check_true
private theorem target115851 : target (flat 115851) = 50461 := of_decide_eq_true (by kernel_check_true)

private theorem move115852 : moveTest 115852 = true := by kernel_check_true
private theorem target115852 : target (flat 115852) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115853 : moveTest 115853 = true := by kernel_check_true
private theorem target115853 : target (flat 115853) = 50453 := of_decide_eq_true (by kernel_check_true)

private theorem move115854 : moveTest 115854 = true := by kernel_check_true
private theorem target115854 : target (flat 115854) = 50455 := of_decide_eq_true (by kernel_check_true)

private theorem move115855 : moveTest 115855 = true := by kernel_check_true
private theorem target115855 : target (flat 115855) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115856 : moveTest 115856 = true := by kernel_check_true
private theorem target115856 : target (flat 115856) = 50465 := of_decide_eq_true (by kernel_check_true)

private theorem move115857 : moveTest 115857 = true := by kernel_check_true
private theorem target115857 : target (flat 115857) = 50455 := of_decide_eq_true (by kernel_check_true)

private theorem move115858 : moveTest 115858 = true := by kernel_check_true
private theorem target115858 : target (flat 115858) = 50455 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 115851 ≤ a) (hi : a < 115859) :
    CheckedAddress a := by
  have choice : a = 115851 ∨ a = 115852 ∨ a = 115853 ∨ a = 115854 ∨ a = 115855 ∨ a = 115856 ∨ a = 115857 ∨ a = 115858 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115851]
    exact ⟨move115851, price50461⟩
  · unfold CheckedAddress
    rw [target115852]
    exact ⟨move115852, price50454⟩
  · unfold CheckedAddress
    rw [target115853]
    exact ⟨move115853, price50453⟩
  · unfold CheckedAddress
    rw [target115854]
    exact ⟨move115854, price50455⟩
  · unfold CheckedAddress
    rw [target115855]
    exact ⟨move115855, price50473⟩
  · unfold CheckedAddress
    rw [target115856]
    exact ⟨move115856, price50465⟩
  · unfold CheckedAddress
    rw [target115857]
    exact ⟨move115857, price50455⟩
  · unfold CheckedAddress
    rw [target115858]
    exact ⟨move115858, price50455⟩

end Levine.RankThreeLowCharts.Chart1514
