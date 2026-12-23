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

private theorem move115843 : moveTest 115843 = true := by kernel_check_true
private theorem target115843 : target (flat 115843) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115844 : moveTest 115844 = true := by kernel_check_true
private theorem target115844 : target (flat 115844) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115845 : moveTest 115845 = true := by kernel_check_true
private theorem target115845 : target (flat 115845) = 50461 := of_decide_eq_true (by kernel_check_true)

private theorem move115846 : moveTest 115846 = true := by kernel_check_true
private theorem target115846 : target (flat 115846) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115847 : moveTest 115847 = true := by kernel_check_true
private theorem target115847 : target (flat 115847) = 50453 := of_decide_eq_true (by kernel_check_true)

private theorem move115848 : moveTest 115848 = true := by kernel_check_true
private theorem target115848 : target (flat 115848) = 50455 := of_decide_eq_true (by kernel_check_true)

private theorem move115849 : moveTest 115849 = true := by kernel_check_true
private theorem target115849 : target (flat 115849) = 50473 := of_decide_eq_true (by kernel_check_true)

private theorem move115850 : moveTest 115850 = true := by kernel_check_true
private theorem target115850 : target (flat 115850) = 50465 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 115843 ≤ a) (hi : a < 115851) :
    CheckedAddress a := by
  have choice : a = 115843 ∨ a = 115844 ∨ a = 115845 ∨ a = 115846 ∨ a = 115847 ∨ a = 115848 ∨ a = 115849 ∨ a = 115850 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115843]
    exact ⟨move115843, price50454⟩
  · unfold CheckedAddress
    rw [target115844]
    exact ⟨move115844, price50473⟩
  · unfold CheckedAddress
    rw [target115845]
    exact ⟨move115845, price50461⟩
  · unfold CheckedAddress
    rw [target115846]
    exact ⟨move115846, price50454⟩
  · unfold CheckedAddress
    rw [target115847]
    exact ⟨move115847, price50453⟩
  · unfold CheckedAddress
    rw [target115848]
    exact ⟨move115848, price50455⟩
  · unfold CheckedAddress
    rw [target115849]
    exact ⟨move115849, price50473⟩
  · unfold CheckedAddress
    rw [target115850]
    exact ⟨move115850, price50465⟩

end Levine.RankThreeLowCharts.Chart1514
