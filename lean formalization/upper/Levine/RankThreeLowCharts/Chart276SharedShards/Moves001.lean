import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56555 : moveTest 56555 = true := by kernel_check_true
private theorem target56555 : target (flat 56555) = 18749 := of_decide_eq_true (by kernel_check_true)

private theorem move56556 : moveTest 56556 = true := by kernel_check_true
private theorem target56556 : target (flat 56556) = 18746 := of_decide_eq_true (by kernel_check_true)

private theorem move56557 : moveTest 56557 = true := by kernel_check_true
private theorem target56557 : target (flat 56557) = 18754 := of_decide_eq_true (by kernel_check_true)

private theorem move56558 : moveTest 56558 = true := by kernel_check_true
private theorem target56558 : target (flat 56558) = 18710 := of_decide_eq_true (by kernel_check_true)

private theorem move56559 : moveTest 56559 = true := by kernel_check_true
private theorem target56559 : target (flat 56559) = 18764 := of_decide_eq_true (by kernel_check_true)

private theorem move56560 : moveTest 56560 = true := by kernel_check_true
private theorem target56560 : target (flat 56560) = 18713 := of_decide_eq_true (by kernel_check_true)

private theorem move56561 : moveTest 56561 = true := by kernel_check_true
private theorem target56561 : target (flat 56561) = 18785 := of_decide_eq_true (by kernel_check_true)

private theorem move56562 : moveTest 56562 = true := by kernel_check_true
private theorem target56562 : target (flat 56562) = 18782 := of_decide_eq_true (by kernel_check_true)

private theorem move56563 : moveTest 56563 = true := by kernel_check_true
private theorem target56563 : target (flat 56563) = 18736 := of_decide_eq_true (by kernel_check_true)

private theorem move56564 : moveTest 56564 = true := by kernel_check_true
private theorem target56564 : target (flat 56564) = 18730 := of_decide_eq_true (by kernel_check_true)

private theorem move56565 : moveTest 56565 = true := by kernel_check_true
private theorem target56565 : target (flat 56565) = 18737 := of_decide_eq_true (by kernel_check_true)

private theorem move56566 : moveTest 56566 = true := by kernel_check_true
private theorem target56566 : target (flat 56566) = 18727 := of_decide_eq_true (by kernel_check_true)

private theorem move56567 : moveTest 56567 = true := by kernel_check_true
private theorem target56567 : target (flat 56567) = 18741 := of_decide_eq_true (by kernel_check_true)

private theorem move56568 : moveTest 56568 = true := by kernel_check_true
private theorem target56568 : target (flat 56568) = 18722 := of_decide_eq_true (by kernel_check_true)

private theorem move56569 : moveTest 56569 = true := by kernel_check_true
private theorem target56569 : target (flat 56569) = 18770 := of_decide_eq_true (by kernel_check_true)

private theorem move56570 : moveTest 56570 = true := by kernel_check_true
private theorem target56570 : target (flat 56570) = 18761 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 56555 ≤ a) (hi : a < 56571) :
    CheckedAddress a := by
  have choice : a = 56555 ∨ a = 56556 ∨ a = 56557 ∨ a = 56558 ∨ a = 56559 ∨ a = 56560 ∨ a = 56561 ∨ a = 56562 ∨ a = 56563 ∨ a = 56564 ∨ a = 56565 ∨ a = 56566 ∨ a = 56567 ∨ a = 56568 ∨ a = 56569 ∨ a = 56570 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56555]
    exact ⟨move56555, price18749⟩
  · unfold CheckedAddress
    rw [target56556]
    exact ⟨move56556, price18746⟩
  · unfold CheckedAddress
    rw [target56557]
    exact ⟨move56557, price18754⟩
  · unfold CheckedAddress
    rw [target56558]
    exact ⟨move56558, price18710⟩
  · unfold CheckedAddress
    rw [target56559]
    exact ⟨move56559, price18764⟩
  · unfold CheckedAddress
    rw [target56560]
    exact ⟨move56560, price18713⟩
  · unfold CheckedAddress
    rw [target56561]
    exact ⟨move56561, price18785⟩
  · unfold CheckedAddress
    rw [target56562]
    exact ⟨move56562, price18782⟩
  · unfold CheckedAddress
    rw [target56563]
    exact ⟨move56563, price18736⟩
  · unfold CheckedAddress
    rw [target56564]
    exact ⟨move56564, price18730⟩
  · unfold CheckedAddress
    rw [target56565]
    exact ⟨move56565, price18737⟩
  · unfold CheckedAddress
    rw [target56566]
    exact ⟨move56566, price18727⟩
  · unfold CheckedAddress
    rw [target56567]
    exact ⟨move56567, price18741⟩
  · unfold CheckedAddress
    rw [target56568]
    exact ⟨move56568, price18722⟩
  · unfold CheckedAddress
    rw [target56569]
    exact ⟨move56569, price18770⟩
  · unfold CheckedAddress
    rw [target56570]
    exact ⟨move56570, price18761⟩

end Levine.RankThreeLowCharts.Chart276
