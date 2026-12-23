import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85603 : moveTest 85603 = true := by kernel_check_true
private theorem target85603 : target (flat 85603) = 34503 := of_decide_eq_true (by kernel_check_true)

private theorem move85604 : moveTest 85604 = true := by kernel_check_true
private theorem target85604 : target (flat 85604) = 34532 := of_decide_eq_true (by kernel_check_true)

private theorem move85605 : moveTest 85605 = true := by kernel_check_true
private theorem target85605 : target (flat 85605) = 34532 := of_decide_eq_true (by kernel_check_true)

private theorem move85606 : moveTest 85606 = true := by kernel_check_true
private theorem target85606 : target (flat 85606) = 34469 := of_decide_eq_true (by kernel_check_true)

private theorem move85607 : moveTest 85607 = true := by kernel_check_true
private theorem target85607 : target (flat 85607) = 34507 := of_decide_eq_true (by kernel_check_true)

private theorem move85608 : moveTest 85608 = true := by kernel_check_true
private theorem target85608 : target (flat 85608) = 34504 := of_decide_eq_true (by kernel_check_true)

private theorem move85609 : moveTest 85609 = true := by kernel_check_true
private theorem target85609 : target (flat 85609) = 34507 := of_decide_eq_true (by kernel_check_true)

private theorem move85610 : moveTest 85610 = true := by kernel_check_true
private theorem target85610 : target (flat 85610) = 34502 := of_decide_eq_true (by kernel_check_true)

private theorem move85611 : moveTest 85611 = true := by kernel_check_true
private theorem target85611 : target (flat 85611) = 34515 := of_decide_eq_true (by kernel_check_true)

private theorem move85612 : moveTest 85612 = true := by kernel_check_true
private theorem target85612 : target (flat 85612) = 34513 := of_decide_eq_true (by kernel_check_true)

private theorem move85613 : moveTest 85613 = true := by kernel_check_true
private theorem target85613 : target (flat 85613) = 34475 := of_decide_eq_true (by kernel_check_true)

private theorem move85614 : moveTest 85614 = true := by kernel_check_true
private theorem target85614 : target (flat 85614) = 34506 := of_decide_eq_true (by kernel_check_true)

private theorem move85615 : moveTest 85615 = true := by kernel_check_true
private theorem target85615 : target (flat 85615) = 34539 := of_decide_eq_true (by kernel_check_true)

private theorem move85616 : moveTest 85616 = true := by kernel_check_true
private theorem target85616 : target (flat 85616) = 34534 := of_decide_eq_true (by kernel_check_true)

private theorem move85617 : moveTest 85617 = true := by kernel_check_true
private theorem target85617 : target (flat 85617) = 34551 := of_decide_eq_true (by kernel_check_true)

private theorem move85618 : moveTest 85618 = true := by kernel_check_true
private theorem target85618 : target (flat 85618) = 34513 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 85603 ≤ a) (hi : a < 85619) :
    CheckedAddress a := by
  have choice : a = 85603 ∨ a = 85604 ∨ a = 85605 ∨ a = 85606 ∨ a = 85607 ∨ a = 85608 ∨ a = 85609 ∨ a = 85610 ∨ a = 85611 ∨ a = 85612 ∨ a = 85613 ∨ a = 85614 ∨ a = 85615 ∨ a = 85616 ∨ a = 85617 ∨ a = 85618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85603]
    exact ⟨move85603, price34503⟩
  · unfold CheckedAddress
    rw [target85604]
    exact ⟨move85604, price34532⟩
  · unfold CheckedAddress
    rw [target85605]
    exact ⟨move85605, price34532⟩
  · unfold CheckedAddress
    rw [target85606]
    exact ⟨move85606, price34469⟩
  · unfold CheckedAddress
    rw [target85607]
    exact ⟨move85607, price34507⟩
  · unfold CheckedAddress
    rw [target85608]
    exact ⟨move85608, price34504⟩
  · unfold CheckedAddress
    rw [target85609]
    exact ⟨move85609, price34507⟩
  · unfold CheckedAddress
    rw [target85610]
    exact ⟨move85610, price34502⟩
  · unfold CheckedAddress
    rw [target85611]
    exact ⟨move85611, price34515⟩
  · unfold CheckedAddress
    rw [target85612]
    exact ⟨move85612, price34513⟩
  · unfold CheckedAddress
    rw [target85613]
    exact ⟨move85613, price34475⟩
  · unfold CheckedAddress
    rw [target85614]
    exact ⟨move85614, price34506⟩
  · unfold CheckedAddress
    rw [target85615]
    exact ⟨move85615, price34539⟩
  · unfold CheckedAddress
    rw [target85616]
    exact ⟨move85616, price34534⟩
  · unfold CheckedAddress
    rw [target85617]
    exact ⟨move85617, price34551⟩
  · unfold CheckedAddress
    rw [target85618]
    exact ⟨move85618, price34513⟩

end Levine.RankThreeLowCharts.Chart576
