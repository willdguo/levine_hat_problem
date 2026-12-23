import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27607 : moveTest 27607 = true := by kernel_check_true
private theorem target27607 : target (flat 27607) = 6731 := of_decide_eq_true (by kernel_check_true)

private theorem move27608 : moveTest 27608 = true := by kernel_check_true
private theorem target27608 : target (flat 27608) = 6755 := of_decide_eq_true (by kernel_check_true)

private theorem move27609 : moveTest 27609 = true := by kernel_check_true
private theorem target27609 : target (flat 27609) = 6751 := of_decide_eq_true (by kernel_check_true)

private theorem move27610 : moveTest 27610 = true := by kernel_check_true
private theorem target27610 : target (flat 27610) = 6738 := of_decide_eq_true (by kernel_check_true)

private theorem move27611 : moveTest 27611 = true := by kernel_check_true
private theorem target27611 : target (flat 27611) = 6762 := of_decide_eq_true (by kernel_check_true)

private theorem move27612 : moveTest 27612 = true := by kernel_check_true
private theorem target27612 : target (flat 27612) = 6775 := of_decide_eq_true (by kernel_check_true)

private theorem move27613 : moveTest 27613 = true := by kernel_check_true
private theorem target27613 : target (flat 27613) = 6827 := of_decide_eq_true (by kernel_check_true)

private theorem move27614 : moveTest 27614 = true := by kernel_check_true
private theorem target27614 : target (flat 27614) = 6816 := of_decide_eq_true (by kernel_check_true)

private theorem move27615 : moveTest 27615 = true := by kernel_check_true
private theorem target27615 : target (flat 27615) = 6787 := of_decide_eq_true (by kernel_check_true)

private theorem move27616 : moveTest 27616 = true := by kernel_check_true
private theorem target27616 : target (flat 27616) = 6739 := of_decide_eq_true (by kernel_check_true)

private theorem move27617 : moveTest 27617 = true := by kernel_check_true
private theorem target27617 : target (flat 27617) = 6763 := of_decide_eq_true (by kernel_check_true)

private theorem move27618 : moveTest 27618 = true := by kernel_check_true
private theorem target27618 : target (flat 27618) = 6817 := of_decide_eq_true (by kernel_check_true)

private theorem move27619 : moveTest 27619 = true := by kernel_check_true
private theorem target27619 : target (flat 27619) = 6801 := of_decide_eq_true (by kernel_check_true)

private theorem move27620 : moveTest 27620 = true := by kernel_check_true
private theorem target27620 : target (flat 27620) = 6783 := of_decide_eq_true (by kernel_check_true)

private theorem move27621 : moveTest 27621 = true := by kernel_check_true
private theorem target27621 : target (flat 27621) = 6787 := of_decide_eq_true (by kernel_check_true)

private theorem move27622 : moveTest 27622 = true := by kernel_check_true
private theorem target27622 : target (flat 27622) = 6739 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 27607 ≤ a) (hi : a < 27623) :
    CheckedAddress a := by
  have choice : a = 27607 ∨ a = 27608 ∨ a = 27609 ∨ a = 27610 ∨ a = 27611 ∨ a = 27612 ∨ a = 27613 ∨ a = 27614 ∨ a = 27615 ∨ a = 27616 ∨ a = 27617 ∨ a = 27618 ∨ a = 27619 ∨ a = 27620 ∨ a = 27621 ∨ a = 27622 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27607]
    exact ⟨move27607, price6731⟩
  · unfold CheckedAddress
    rw [target27608]
    exact ⟨move27608, price6755⟩
  · unfold CheckedAddress
    rw [target27609]
    exact ⟨move27609, price6751⟩
  · unfold CheckedAddress
    rw [target27610]
    exact ⟨move27610, price6738⟩
  · unfold CheckedAddress
    rw [target27611]
    exact ⟨move27611, price6762⟩
  · unfold CheckedAddress
    rw [target27612]
    exact ⟨move27612, price6775⟩
  · unfold CheckedAddress
    rw [target27613]
    exact ⟨move27613, price6827⟩
  · unfold CheckedAddress
    rw [target27614]
    exact ⟨move27614, price6816⟩
  · unfold CheckedAddress
    rw [target27615]
    exact ⟨move27615, price6787⟩
  · unfold CheckedAddress
    rw [target27616]
    exact ⟨move27616, price6739⟩
  · unfold CheckedAddress
    rw [target27617]
    exact ⟨move27617, price6763⟩
  · unfold CheckedAddress
    rw [target27618]
    exact ⟨move27618, price6817⟩
  · unfold CheckedAddress
    rw [target27619]
    exact ⟨move27619, price6801⟩
  · unfold CheckedAddress
    rw [target27620]
    exact ⟨move27620, price6783⟩
  · unfold CheckedAddress
    rw [target27621]
    exact ⟨move27621, price6787⟩
  · unfold CheckedAddress
    rw [target27622]
    exact ⟨move27622, price6739⟩

end Levine.RankThreeLowCharts.Chart73
