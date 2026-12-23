import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110468 : moveTest 110468 = true := by kernel_check_true
private theorem target110468 : target (flat 110468) = 46745 := of_decide_eq_true (by kernel_check_true)

private theorem move110469 : moveTest 110469 = true := by kernel_check_true
private theorem target110469 : target (flat 110469) = 46775 := of_decide_eq_true (by kernel_check_true)

private theorem move110470 : moveTest 110470 = true := by kernel_check_true
private theorem target110470 : target (flat 110470) = 46747 := of_decide_eq_true (by kernel_check_true)

private theorem move110471 : moveTest 110471 = true := by kernel_check_true
private theorem target110471 : target (flat 110471) = 46758 := of_decide_eq_true (by kernel_check_true)

private theorem move110472 : moveTest 110472 = true := by kernel_check_true
private theorem target110472 : target (flat 110472) = 46724 := of_decide_eq_true (by kernel_check_true)

private theorem move110473 : moveTest 110473 = true := by kernel_check_true
private theorem target110473 : target (flat 110473) = 46774 := of_decide_eq_true (by kernel_check_true)

private theorem move110474 : moveTest 110474 = true := by kernel_check_true
private theorem target110474 : target (flat 110474) = 46757 := of_decide_eq_true (by kernel_check_true)

private theorem move110475 : moveTest 110475 = true := by kernel_check_true
private theorem target110475 : target (flat 110475) = 46734 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 110468 ≤ a) (hi : a < 110476) :
    CheckedAddress a := by
  have choice : a = 110468 ∨ a = 110469 ∨ a = 110470 ∨ a = 110471 ∨ a = 110472 ∨ a = 110473 ∨ a = 110474 ∨ a = 110475 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110468]
    exact ⟨move110468, price46745⟩
  · unfold CheckedAddress
    rw [target110469]
    exact ⟨move110469, price46775⟩
  · unfold CheckedAddress
    rw [target110470]
    exact ⟨move110470, price46747⟩
  · unfold CheckedAddress
    rw [target110471]
    exact ⟨move110471, price46758⟩
  · unfold CheckedAddress
    rw [target110472]
    exact ⟨move110472, price46724⟩
  · unfold CheckedAddress
    rw [target110473]
    exact ⟨move110473, price46774⟩
  · unfold CheckedAddress
    rw [target110474]
    exact ⟨move110474, price46757⟩
  · unfold CheckedAddress
    rw [target110475]
    exact ⟨move110475, price46734⟩

end Levine.RankThreeLowCharts.Chart1194
