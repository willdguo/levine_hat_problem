import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85715 : moveTest 85715 = true := by kernel_check_true
private theorem target85715 : target (flat 85715) = 34494 := of_decide_eq_true (by kernel_check_true)

private theorem move85716 : moveTest 85716 = true := by kernel_check_true
private theorem target85716 : target (flat 85716) = 34495 := of_decide_eq_true (by kernel_check_true)

private theorem move85717 : moveTest 85717 = true := by kernel_check_true
private theorem target85717 : target (flat 85717) = 34468 := of_decide_eq_true (by kernel_check_true)

private theorem move85718 : moveTest 85718 = true := by kernel_check_true
private theorem target85718 : target (flat 85718) = 34485 := of_decide_eq_true (by kernel_check_true)

private theorem move85719 : moveTest 85719 = true := by kernel_check_true
private theorem target85719 : target (flat 85719) = 34483 := of_decide_eq_true (by kernel_check_true)

private theorem move85720 : moveTest 85720 = true := by kernel_check_true
private theorem target85720 : target (flat 85720) = 34491 := of_decide_eq_true (by kernel_check_true)

private theorem move85721 : moveTest 85721 = true := by kernel_check_true
private theorem target85721 : target (flat 85721) = 34492 := of_decide_eq_true (by kernel_check_true)

private theorem move85722 : moveTest 85722 = true := by kernel_check_true
private theorem target85722 : target (flat 85722) = 34493 := of_decide_eq_true (by kernel_check_true)

private theorem move85723 : moveTest 85723 = true := by kernel_check_true
private theorem target85723 : target (flat 85723) = 34482 := of_decide_eq_true (by kernel_check_true)

private theorem move85724 : moveTest 85724 = true := by kernel_check_true
private theorem target85724 : target (flat 85724) = 34479 := of_decide_eq_true (by kernel_check_true)

private theorem move85725 : moveTest 85725 = true := by kernel_check_true
private theorem target85725 : target (flat 85725) = 34499 := of_decide_eq_true (by kernel_check_true)

private theorem move85726 : moveTest 85726 = true := by kernel_check_true
private theorem target85726 : target (flat 85726) = 34473 := of_decide_eq_true (by kernel_check_true)

private theorem move85727 : moveTest 85727 = true := by kernel_check_true
private theorem target85727 : target (flat 85727) = 34489 := of_decide_eq_true (by kernel_check_true)

private theorem move85728 : moveTest 85728 = true := by kernel_check_true
private theorem target85728 : target (flat 85728) = 34528 := of_decide_eq_true (by kernel_check_true)

private theorem move85729 : moveTest 85729 = true := by kernel_check_true
private theorem target85729 : target (flat 85729) = 34526 := of_decide_eq_true (by kernel_check_true)

private theorem move85730 : moveTest 85730 = true := by kernel_check_true
private theorem target85730 : target (flat 85730) = 34550 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 85715 ≤ a) (hi : a < 85731) :
    CheckedAddress a := by
  have choice : a = 85715 ∨ a = 85716 ∨ a = 85717 ∨ a = 85718 ∨ a = 85719 ∨ a = 85720 ∨ a = 85721 ∨ a = 85722 ∨ a = 85723 ∨ a = 85724 ∨ a = 85725 ∨ a = 85726 ∨ a = 85727 ∨ a = 85728 ∨ a = 85729 ∨ a = 85730 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85715]
    exact ⟨move85715, price34494⟩
  · unfold CheckedAddress
    rw [target85716]
    exact ⟨move85716, price34495⟩
  · unfold CheckedAddress
    rw [target85717]
    exact ⟨move85717, price34468⟩
  · unfold CheckedAddress
    rw [target85718]
    exact ⟨move85718, price34485⟩
  · unfold CheckedAddress
    rw [target85719]
    exact ⟨move85719, price34483⟩
  · unfold CheckedAddress
    rw [target85720]
    exact ⟨move85720, price34491⟩
  · unfold CheckedAddress
    rw [target85721]
    exact ⟨move85721, price34492⟩
  · unfold CheckedAddress
    rw [target85722]
    exact ⟨move85722, price34493⟩
  · unfold CheckedAddress
    rw [target85723]
    exact ⟨move85723, price34482⟩
  · unfold CheckedAddress
    rw [target85724]
    exact ⟨move85724, price34479⟩
  · unfold CheckedAddress
    rw [target85725]
    exact ⟨move85725, price34499⟩
  · unfold CheckedAddress
    rw [target85726]
    exact ⟨move85726, price34473⟩
  · unfold CheckedAddress
    rw [target85727]
    exact ⟨move85727, price34489⟩
  · unfold CheckedAddress
    rw [target85728]
    exact ⟨move85728, price34528⟩
  · unfold CheckedAddress
    rw [target85729]
    exact ⟨move85729, price34526⟩
  · unfold CheckedAddress
    rw [target85730]
    exact ⟨move85730, price34550⟩

end Levine.RankThreeLowCharts.Chart576
