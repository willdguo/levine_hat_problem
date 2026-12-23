import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56619 : moveTest 56619 = true := by kernel_check_true
private theorem target56619 : target (flat 56619) = 18780 := of_decide_eq_true (by kernel_check_true)

private theorem move56620 : moveTest 56620 = true := by kernel_check_true
private theorem target56620 : target (flat 56620) = 18784 := of_decide_eq_true (by kernel_check_true)

private theorem move56621 : moveTest 56621 = true := by kernel_check_true
private theorem target56621 : target (flat 56621) = 18712 := of_decide_eq_true (by kernel_check_true)

private theorem move56622 : moveTest 56622 = true := by kernel_check_true
private theorem target56622 : target (flat 56622) = 18784 := of_decide_eq_true (by kernel_check_true)

private theorem move56623 : moveTest 56623 = true := by kernel_check_true
private theorem target56623 : target (flat 56623) = 18780 := of_decide_eq_true (by kernel_check_true)

private theorem move56624 : moveTest 56624 = true := by kernel_check_true
private theorem target56624 : target (flat 56624) = 18735 := of_decide_eq_true (by kernel_check_true)

private theorem move56625 : moveTest 56625 = true := by kernel_check_true
private theorem target56625 : target (flat 56625) = 18728 := of_decide_eq_true (by kernel_check_true)

private theorem move56626 : moveTest 56626 = true := by kernel_check_true
private theorem target56626 : target (flat 56626) = 18789 := of_decide_eq_true (by kernel_check_true)

private theorem move56627 : moveTest 56627 = true := by kernel_check_true
private theorem target56627 : target (flat 56627) = 18740 := of_decide_eq_true (by kernel_check_true)

private theorem move56628 : moveTest 56628 = true := by kernel_check_true
private theorem target56628 : target (flat 56628) = 18786 := of_decide_eq_true (by kernel_check_true)

private theorem move56629 : moveTest 56629 = true := by kernel_check_true
private theorem target56629 : target (flat 56629) = 18779 := of_decide_eq_true (by kernel_check_true)

private theorem move56630 : moveTest 56630 = true := by kernel_check_true
private theorem target56630 : target (flat 56630) = 18790 := of_decide_eq_true (by kernel_check_true)

private theorem move56631 : moveTest 56631 = true := by kernel_check_true
private theorem target56631 : target (flat 56631) = 18776 := of_decide_eq_true (by kernel_check_true)

private theorem move56632 : moveTest 56632 = true := by kernel_check_true
private theorem target56632 : target (flat 56632) = 18781 := of_decide_eq_true (by kernel_check_true)

private theorem move56633 : moveTest 56633 = true := by kernel_check_true
private theorem target56633 : target (flat 56633) = 18772 := of_decide_eq_true (by kernel_check_true)

private theorem move56634 : moveTest 56634 = true := by kernel_check_true
private theorem target56634 : target (flat 56634) = 18788 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 56619 ≤ a) (hi : a < 56635) :
    CheckedAddress a := by
  have choice : a = 56619 ∨ a = 56620 ∨ a = 56621 ∨ a = 56622 ∨ a = 56623 ∨ a = 56624 ∨ a = 56625 ∨ a = 56626 ∨ a = 56627 ∨ a = 56628 ∨ a = 56629 ∨ a = 56630 ∨ a = 56631 ∨ a = 56632 ∨ a = 56633 ∨ a = 56634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56619]
    exact ⟨move56619, price18780⟩
  · unfold CheckedAddress
    rw [target56620]
    exact ⟨move56620, price18784⟩
  · unfold CheckedAddress
    rw [target56621]
    exact ⟨move56621, price18712⟩
  · unfold CheckedAddress
    rw [target56622]
    exact ⟨move56622, price18784⟩
  · unfold CheckedAddress
    rw [target56623]
    exact ⟨move56623, price18780⟩
  · unfold CheckedAddress
    rw [target56624]
    exact ⟨move56624, price18735⟩
  · unfold CheckedAddress
    rw [target56625]
    exact ⟨move56625, price18728⟩
  · unfold CheckedAddress
    rw [target56626]
    exact ⟨move56626, price18789⟩
  · unfold CheckedAddress
    rw [target56627]
    exact ⟨move56627, price18740⟩
  · unfold CheckedAddress
    rw [target56628]
    exact ⟨move56628, price18786⟩
  · unfold CheckedAddress
    rw [target56629]
    exact ⟨move56629, price18779⟩
  · unfold CheckedAddress
    rw [target56630]
    exact ⟨move56630, price18790⟩
  · unfold CheckedAddress
    rw [target56631]
    exact ⟨move56631, price18776⟩
  · unfold CheckedAddress
    rw [target56632]
    exact ⟨move56632, price18781⟩
  · unfold CheckedAddress
    rw [target56633]
    exact ⟨move56633, price18772⟩
  · unfold CheckedAddress
    rw [target56634]
    exact ⟨move56634, price18788⟩

end Levine.RankThreeLowCharts.Chart276
