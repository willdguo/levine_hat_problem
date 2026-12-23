import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115787 : moveTest 115787 = true := by kernel_check_true
private theorem target115787 : target (flat 115787) = 50445 := of_decide_eq_true (by kernel_check_true)

private theorem move115788 : moveTest 115788 = true := by kernel_check_true
private theorem target115788 : target (flat 115788) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115789 : moveTest 115789 = true := by kernel_check_true
private theorem target115789 : target (flat 115789) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115790 : moveTest 115790 = true := by kernel_check_true
private theorem target115790 : target (flat 115790) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115791 : moveTest 115791 = true := by kernel_check_true
private theorem target115791 : target (flat 115791) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115792 : moveTest 115792 = true := by kernel_check_true
private theorem target115792 : target (flat 115792) = 50459 := of_decide_eq_true (by kernel_check_true)

private theorem move115793 : moveTest 115793 = true := by kernel_check_true
private theorem target115793 : target (flat 115793) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115794 : moveTest 115794 = true := by kernel_check_true
private theorem target115794 : target (flat 115794) = 50477 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 115787 ≤ a) (hi : a < 115795) :
    CheckedAddress a := by
  have choice : a = 115787 ∨ a = 115788 ∨ a = 115789 ∨ a = 115790 ∨ a = 115791 ∨ a = 115792 ∨ a = 115793 ∨ a = 115794 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115787]
    exact ⟨move115787, price50445⟩
  · unfold CheckedAddress
    rw [target115788]
    exact ⟨move115788, price50470⟩
  · unfold CheckedAddress
    rw [target115789]
    exact ⟨move115789, price50470⟩
  · unfold CheckedAddress
    rw [target115790]
    exact ⟨move115790, price50480⟩
  · unfold CheckedAddress
    rw [target115791]
    exact ⟨move115791, price50480⟩
  · unfold CheckedAddress
    rw [target115792]
    exact ⟨move115792, price50459⟩
  · unfold CheckedAddress
    rw [target115793]
    exact ⟨move115793, price50476⟩
  · unfold CheckedAddress
    rw [target115794]
    exact ⟨move115794, price50477⟩

end Levine.RankThreeLowCharts.Chart1514
