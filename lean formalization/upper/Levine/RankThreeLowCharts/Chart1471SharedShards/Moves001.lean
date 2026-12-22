import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114627 : moveTest 114627 = true := by kernel_check_true
private theorem target114627 : target (flat 114627) = 50099 := of_decide_eq_true (by kernel_check_true)

private theorem move114628 : moveTest 114628 = true := by kernel_check_true
private theorem target114628 : target (flat 114628) = 50094 := of_decide_eq_true (by kernel_check_true)

private theorem move114629 : moveTest 114629 = true := by kernel_check_true
private theorem target114629 : target (flat 114629) = 50103 := of_decide_eq_true (by kernel_check_true)

private theorem move114630 : moveTest 114630 = true := by kernel_check_true
private theorem target114630 : target (flat 114630) = 50101 := of_decide_eq_true (by kernel_check_true)

private theorem move114631 : moveTest 114631 = true := by kernel_check_true
private theorem target114631 : target (flat 114631) = 50103 := of_decide_eq_true (by kernel_check_true)

private theorem move114632 : moveTest 114632 = true := by kernel_check_true
private theorem target114632 : target (flat 114632) = 50101 := of_decide_eq_true (by kernel_check_true)

private theorem move114633 : moveTest 114633 = true := by kernel_check_true
private theorem target114633 : target (flat 114633) = 50118 := of_decide_eq_true (by kernel_check_true)

private theorem move114634 : moveTest 114634 = true := by kernel_check_true
private theorem target114634 : target (flat 114634) = 50122 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 114627 ≤ a) (hi : a < 114635) :
    CheckedAddress a := by
  have choice : a = 114627 ∨ a = 114628 ∨ a = 114629 ∨ a = 114630 ∨ a = 114631 ∨ a = 114632 ∨ a = 114633 ∨ a = 114634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114627]
    exact ⟨move114627, price50099⟩
  · unfold CheckedAddress
    rw [target114628]
    exact ⟨move114628, price50094⟩
  · unfold CheckedAddress
    rw [target114629]
    exact ⟨move114629, price50103⟩
  · unfold CheckedAddress
    rw [target114630]
    exact ⟨move114630, price50101⟩
  · unfold CheckedAddress
    rw [target114631]
    exact ⟨move114631, price50103⟩
  · unfold CheckedAddress
    rw [target114632]
    exact ⟨move114632, price50101⟩
  · unfold CheckedAddress
    rw [target114633]
    exact ⟨move114633, price50118⟩
  · unfold CheckedAddress
    rw [target114634]
    exact ⟨move114634, price50122⟩

end Levine.RankThreeLowCharts.Chart1471
