import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115659 : moveTest 115659 = true := by kernel_check_true
private theorem target115659 : target (flat 115659) = 50444 := of_decide_eq_true (by kernel_check_true)

private theorem move115660 : moveTest 115660 = true := by kernel_check_true
private theorem target115660 : target (flat 115660) = 50458 := of_decide_eq_true (by kernel_check_true)

private theorem move115661 : moveTest 115661 = true := by kernel_check_true
private theorem target115661 : target (flat 115661) = 50455 := of_decide_eq_true (by kernel_check_true)

private theorem move115662 : moveTest 115662 = true := by kernel_check_true
private theorem target115662 : target (flat 115662) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115663 : moveTest 115663 = true := by kernel_check_true
private theorem target115663 : target (flat 115663) = 50455 := of_decide_eq_true (by kernel_check_true)

private theorem move115664 : moveTest 115664 = true := by kernel_check_true
private theorem target115664 : target (flat 115664) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115665 : moveTest 115665 = true := by kernel_check_true
private theorem target115665 : target (flat 115665) = 50461 := of_decide_eq_true (by kernel_check_true)

private theorem move115666 : moveTest 115666 = true := by kernel_check_true
private theorem target115666 : target (flat 115666) = 50455 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 115659 ≤ a) (hi : a < 115667) :
    CheckedAddress a := by
  have choice : a = 115659 ∨ a = 115660 ∨ a = 115661 ∨ a = 115662 ∨ a = 115663 ∨ a = 115664 ∨ a = 115665 ∨ a = 115666 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115659]
    exact ⟨move115659, price50444⟩
  · unfold CheckedAddress
    rw [target115660]
    exact ⟨move115660, price50458⟩
  · unfold CheckedAddress
    rw [target115661]
    exact ⟨move115661, price50455⟩
  · unfold CheckedAddress
    rw [target115662]
    exact ⟨move115662, price50472⟩
  · unfold CheckedAddress
    rw [target115663]
    exact ⟨move115663, price50455⟩
  · unfold CheckedAddress
    rw [target115664]
    exact ⟨move115664, price50472⟩
  · unfold CheckedAddress
    rw [target115665]
    exact ⟨move115665, price50461⟩
  · unfold CheckedAddress
    rw [target115666]
    exact ⟨move115666, price50455⟩

end Levine.RankThreeLowCharts.Chart1514
