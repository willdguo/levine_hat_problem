import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85763 : moveTest 85763 = true := by kernel_check_true
private theorem target85763 : target (flat 85763) = 34471 := of_decide_eq_true (by kernel_check_true)

private theorem move85764 : moveTest 85764 = true := by kernel_check_true
private theorem target85764 : target (flat 85764) = 34487 := of_decide_eq_true (by kernel_check_true)

private theorem move85765 : moveTest 85765 = true := by kernel_check_true
private theorem target85765 : target (flat 85765) = 34522 := of_decide_eq_true (by kernel_check_true)

private theorem move85766 : moveTest 85766 = true := by kernel_check_true
private theorem target85766 : target (flat 85766) = 34520 := of_decide_eq_true (by kernel_check_true)

private theorem move85767 : moveTest 85767 = true := by kernel_check_true
private theorem target85767 : target (flat 85767) = 34518 := of_decide_eq_true (by kernel_check_true)

private theorem move85768 : moveTest 85768 = true := by kernel_check_true
private theorem target85768 : target (flat 85768) = 34499 := of_decide_eq_true (by kernel_check_true)

private theorem move85769 : moveTest 85769 = true := by kernel_check_true
private theorem target85769 : target (flat 85769) = 34473 := of_decide_eq_true (by kernel_check_true)

private theorem move85770 : moveTest 85770 = true := by kernel_check_true
private theorem target85770 : target (flat 85770) = 34489 := of_decide_eq_true (by kernel_check_true)

private theorem move85771 : moveTest 85771 = true := by kernel_check_true
private theorem target85771 : target (flat 85771) = 34550 := of_decide_eq_true (by kernel_check_true)

private theorem move85772 : moveTest 85772 = true := by kernel_check_true
private theorem target85772 : target (flat 85772) = 34528 := of_decide_eq_true (by kernel_check_true)

private theorem move85773 : moveTest 85773 = true := by kernel_check_true
private theorem target85773 : target (flat 85773) = 34526 := of_decide_eq_true (by kernel_check_true)

private theorem move85774 : moveTest 85774 = true := by kernel_check_true
private theorem target85774 : target (flat 85774) = 34500 := of_decide_eq_true (by kernel_check_true)

private theorem move85775 : moveTest 85775 = true := by kernel_check_true
private theorem target85775 : target (flat 85775) = 34523 := of_decide_eq_true (by kernel_check_true)

private theorem move85776 : moveTest 85776 = true := by kernel_check_true
private theorem target85776 : target (flat 85776) = 34529 := of_decide_eq_true (by kernel_check_true)

private theorem move85777 : moveTest 85777 = true := by kernel_check_true
private theorem target85777 : target (flat 85777) = 34501 := of_decide_eq_true (by kernel_check_true)

private theorem move85778 : moveTest 85778 = true := by kernel_check_true
private theorem target85778 : target (flat 85778) = 34530 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 85763 ≤ a) (hi : a < 85779) :
    CheckedAddress a := by
  have choice : a = 85763 ∨ a = 85764 ∨ a = 85765 ∨ a = 85766 ∨ a = 85767 ∨ a = 85768 ∨ a = 85769 ∨ a = 85770 ∨ a = 85771 ∨ a = 85772 ∨ a = 85773 ∨ a = 85774 ∨ a = 85775 ∨ a = 85776 ∨ a = 85777 ∨ a = 85778 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85763]
    exact ⟨move85763, price34471⟩
  · unfold CheckedAddress
    rw [target85764]
    exact ⟨move85764, price34487⟩
  · unfold CheckedAddress
    rw [target85765]
    exact ⟨move85765, price34522⟩
  · unfold CheckedAddress
    rw [target85766]
    exact ⟨move85766, price34520⟩
  · unfold CheckedAddress
    rw [target85767]
    exact ⟨move85767, price34518⟩
  · unfold CheckedAddress
    rw [target85768]
    exact ⟨move85768, price34499⟩
  · unfold CheckedAddress
    rw [target85769]
    exact ⟨move85769, price34473⟩
  · unfold CheckedAddress
    rw [target85770]
    exact ⟨move85770, price34489⟩
  · unfold CheckedAddress
    rw [target85771]
    exact ⟨move85771, price34550⟩
  · unfold CheckedAddress
    rw [target85772]
    exact ⟨move85772, price34528⟩
  · unfold CheckedAddress
    rw [target85773]
    exact ⟨move85773, price34526⟩
  · unfold CheckedAddress
    rw [target85774]
    exact ⟨move85774, price34500⟩
  · unfold CheckedAddress
    rw [target85775]
    exact ⟨move85775, price34523⟩
  · unfold CheckedAddress
    rw [target85776]
    exact ⟨move85776, price34529⟩
  · unfold CheckedAddress
    rw [target85777]
    exact ⟨move85777, price34501⟩
  · unfold CheckedAddress
    rw [target85778]
    exact ⟨move85778, price34530⟩

end Levine.RankThreeLowCharts.Chart576
