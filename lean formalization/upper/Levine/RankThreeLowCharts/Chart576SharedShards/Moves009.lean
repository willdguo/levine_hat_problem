import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85747 : moveTest 85747 = true := by kernel_check_true
private theorem target85747 : target (flat 85747) = 34498 := of_decide_eq_true (by kernel_check_true)

private theorem move85748 : moveTest 85748 = true := by kernel_check_true
private theorem target85748 : target (flat 85748) = 34472 := of_decide_eq_true (by kernel_check_true)

private theorem move85749 : moveTest 85749 = true := by kernel_check_true
private theorem target85749 : target (flat 85749) = 34488 := of_decide_eq_true (by kernel_check_true)

private theorem move85750 : moveTest 85750 = true := by kernel_check_true
private theorem target85750 : target (flat 85750) = 34549 := of_decide_eq_true (by kernel_check_true)

private theorem move85751 : moveTest 85751 = true := by kernel_check_true
private theorem target85751 : target (flat 85751) = 34527 := of_decide_eq_true (by kernel_check_true)

private theorem move85752 : moveTest 85752 = true := by kernel_check_true
private theorem target85752 : target (flat 85752) = 34496 := of_decide_eq_true (by kernel_check_true)

private theorem move85753 : moveTest 85753 = true := by kernel_check_true
private theorem target85753 : target (flat 85753) = 34470 := of_decide_eq_true (by kernel_check_true)

private theorem move85754 : moveTest 85754 = true := by kernel_check_true
private theorem target85754 : target (flat 85754) = 34486 := of_decide_eq_true (by kernel_check_true)

private theorem move85755 : moveTest 85755 = true := by kernel_check_true
private theorem target85755 : target (flat 85755) = 34521 := of_decide_eq_true (by kernel_check_true)

private theorem move85756 : moveTest 85756 = true := by kernel_check_true
private theorem target85756 : target (flat 85756) = 34519 := of_decide_eq_true (by kernel_check_true)

private theorem move85757 : moveTest 85757 = true := by kernel_check_true
private theorem target85757 : target (flat 85757) = 34468 := of_decide_eq_true (by kernel_check_true)

private theorem move85758 : moveTest 85758 = true := by kernel_check_true
private theorem target85758 : target (flat 85758) = 34491 := of_decide_eq_true (by kernel_check_true)

private theorem move85759 : moveTest 85759 = true := by kernel_check_true
private theorem target85759 : target (flat 85759) = 34485 := of_decide_eq_true (by kernel_check_true)

private theorem move85760 : moveTest 85760 = true := by kernel_check_true
private theorem target85760 : target (flat 85760) = 34483 := of_decide_eq_true (by kernel_check_true)

private theorem move85761 : moveTest 85761 = true := by kernel_check_true
private theorem target85761 : target (flat 85761) = 34482 := of_decide_eq_true (by kernel_check_true)

private theorem move85762 : moveTest 85762 = true := by kernel_check_true
private theorem target85762 : target (flat 85762) = 34497 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 85747 ≤ a) (hi : a < 85763) :
    CheckedAddress a := by
  have choice : a = 85747 ∨ a = 85748 ∨ a = 85749 ∨ a = 85750 ∨ a = 85751 ∨ a = 85752 ∨ a = 85753 ∨ a = 85754 ∨ a = 85755 ∨ a = 85756 ∨ a = 85757 ∨ a = 85758 ∨ a = 85759 ∨ a = 85760 ∨ a = 85761 ∨ a = 85762 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85747]
    exact ⟨move85747, price34498⟩
  · unfold CheckedAddress
    rw [target85748]
    exact ⟨move85748, price34472⟩
  · unfold CheckedAddress
    rw [target85749]
    exact ⟨move85749, price34488⟩
  · unfold CheckedAddress
    rw [target85750]
    exact ⟨move85750, price34549⟩
  · unfold CheckedAddress
    rw [target85751]
    exact ⟨move85751, price34527⟩
  · unfold CheckedAddress
    rw [target85752]
    exact ⟨move85752, price34496⟩
  · unfold CheckedAddress
    rw [target85753]
    exact ⟨move85753, price34470⟩
  · unfold CheckedAddress
    rw [target85754]
    exact ⟨move85754, price34486⟩
  · unfold CheckedAddress
    rw [target85755]
    exact ⟨move85755, price34521⟩
  · unfold CheckedAddress
    rw [target85756]
    exact ⟨move85756, price34519⟩
  · unfold CheckedAddress
    rw [target85757]
    exact ⟨move85757, price34468⟩
  · unfold CheckedAddress
    rw [target85758]
    exact ⟨move85758, price34491⟩
  · unfold CheckedAddress
    rw [target85759]
    exact ⟨move85759, price34485⟩
  · unfold CheckedAddress
    rw [target85760]
    exact ⟨move85760, price34483⟩
  · unfold CheckedAddress
    rw [target85761]
    exact ⟨move85761, price34482⟩
  · unfold CheckedAddress
    rw [target85762]
    exact ⟨move85762, price34497⟩

end Levine.RankThreeLowCharts.Chart576
