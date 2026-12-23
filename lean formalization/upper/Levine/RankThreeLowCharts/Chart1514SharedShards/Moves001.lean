import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115603 : moveTest 115603 = true := by kernel_check_true
private theorem target115603 : target (flat 115603) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115604 : moveTest 115604 = true := by kernel_check_true
private theorem target115604 : target (flat 115604) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115605 : moveTest 115605 = true := by kernel_check_true
private theorem target115605 : target (flat 115605) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115606 : moveTest 115606 = true := by kernel_check_true
private theorem target115606 : target (flat 115606) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115607 : moveTest 115607 = true := by kernel_check_true
private theorem target115607 : target (flat 115607) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115608 : moveTest 115608 = true := by kernel_check_true
private theorem target115608 : target (flat 115608) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115609 : moveTest 115609 = true := by kernel_check_true
private theorem target115609 : target (flat 115609) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115610 : moveTest 115610 = true := by kernel_check_true
private theorem target115610 : target (flat 115610) = 50466 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 115603 ≤ a) (hi : a < 115611) :
    CheckedAddress a := by
  have choice : a = 115603 ∨ a = 115604 ∨ a = 115605 ∨ a = 115606 ∨ a = 115607 ∨ a = 115608 ∨ a = 115609 ∨ a = 115610 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115603]
    exact ⟨move115603, price50470⟩
  · unfold CheckedAddress
    rw [target115604]
    exact ⟨move115604, price50462⟩
  · unfold CheckedAddress
    rw [target115605]
    exact ⟨move115605, price50466⟩
  · unfold CheckedAddress
    rw [target115606]
    exact ⟨move115606, price50466⟩
  · unfold CheckedAddress
    rw [target115607]
    exact ⟨move115607, price50466⟩
  · unfold CheckedAddress
    rw [target115608]
    exact ⟨move115608, price50466⟩
  · unfold CheckedAddress
    rw [target115609]
    exact ⟨move115609, price50466⟩
  · unfold CheckedAddress
    rw [target115610]
    exact ⟨move115610, price50466⟩

end Levine.RankThreeLowCharts.Chart1514
