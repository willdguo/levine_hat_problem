import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85651 : moveTest 85651 = true := by kernel_check_true
private theorem target85651 : target (flat 85651) = 34516 := of_decide_eq_true (by kernel_check_true)

private theorem move85652 : moveTest 85652 = true := by kernel_check_true
private theorem target85652 : target (flat 85652) = 34535 := of_decide_eq_true (by kernel_check_true)

private theorem move85653 : moveTest 85653 = true := by kernel_check_true
private theorem target85653 : target (flat 85653) = 34547 := of_decide_eq_true (by kernel_check_true)

private theorem move85654 : moveTest 85654 = true := by kernel_check_true
private theorem target85654 : target (flat 85654) = 34548 := of_decide_eq_true (by kernel_check_true)

private theorem move85655 : moveTest 85655 = true := by kernel_check_true
private theorem target85655 : target (flat 85655) = 34558 := of_decide_eq_true (by kernel_check_true)

private theorem move85656 : moveTest 85656 = true := by kernel_check_true
private theorem target85656 : target (flat 85656) = 34517 := of_decide_eq_true (by kernel_check_true)

private theorem move85657 : moveTest 85657 = true := by kernel_check_true
private theorem target85657 : target (flat 85657) = 34536 := of_decide_eq_true (by kernel_check_true)

private theorem move85658 : moveTest 85658 = true := by kernel_check_true
private theorem target85658 : target (flat 85658) = 34537 := of_decide_eq_true (by kernel_check_true)

private theorem move85659 : moveTest 85659 = true := by kernel_check_true
private theorem target85659 : target (flat 85659) = 34511 := of_decide_eq_true (by kernel_check_true)

private theorem move85660 : moveTest 85660 = true := by kernel_check_true
private theorem target85660 : target (flat 85660) = 34543 := of_decide_eq_true (by kernel_check_true)

private theorem move85661 : moveTest 85661 = true := by kernel_check_true
private theorem target85661 : target (flat 85661) = 34542 := of_decide_eq_true (by kernel_check_true)

private theorem move85662 : moveTest 85662 = true := by kernel_check_true
private theorem target85662 : target (flat 85662) = 34510 := of_decide_eq_true (by kernel_check_true)

private theorem move85663 : moveTest 85663 = true := by kernel_check_true
private theorem target85663 : target (flat 85663) = 34545 := of_decide_eq_true (by kernel_check_true)

private theorem move85664 : moveTest 85664 = true := by kernel_check_true
private theorem target85664 : target (flat 85664) = 34552 := of_decide_eq_true (by kernel_check_true)

private theorem move85665 : moveTest 85665 = true := by kernel_check_true
private theorem target85665 : target (flat 85665) = 34544 := of_decide_eq_true (by kernel_check_true)

private theorem move85666 : moveTest 85666 = true := by kernel_check_true
private theorem target85666 : target (flat 85666) = 34511 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 85651 ≤ a) (hi : a < 85667) :
    CheckedAddress a := by
  have choice : a = 85651 ∨ a = 85652 ∨ a = 85653 ∨ a = 85654 ∨ a = 85655 ∨ a = 85656 ∨ a = 85657 ∨ a = 85658 ∨ a = 85659 ∨ a = 85660 ∨ a = 85661 ∨ a = 85662 ∨ a = 85663 ∨ a = 85664 ∨ a = 85665 ∨ a = 85666 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85651]
    exact ⟨move85651, price34516⟩
  · unfold CheckedAddress
    rw [target85652]
    exact ⟨move85652, price34535⟩
  · unfold CheckedAddress
    rw [target85653]
    exact ⟨move85653, price34547⟩
  · unfold CheckedAddress
    rw [target85654]
    exact ⟨move85654, price34548⟩
  · unfold CheckedAddress
    rw [target85655]
    exact ⟨move85655, price34558⟩
  · unfold CheckedAddress
    rw [target85656]
    exact ⟨move85656, price34517⟩
  · unfold CheckedAddress
    rw [target85657]
    exact ⟨move85657, price34536⟩
  · unfold CheckedAddress
    rw [target85658]
    exact ⟨move85658, price34537⟩
  · unfold CheckedAddress
    rw [target85659]
    exact ⟨move85659, price34511⟩
  · unfold CheckedAddress
    rw [target85660]
    exact ⟨move85660, price34543⟩
  · unfold CheckedAddress
    rw [target85661]
    exact ⟨move85661, price34542⟩
  · unfold CheckedAddress
    rw [target85662]
    exact ⟨move85662, price34510⟩
  · unfold CheckedAddress
    rw [target85663]
    exact ⟨move85663, price34545⟩
  · unfold CheckedAddress
    rw [target85664]
    exact ⟨move85664, price34552⟩
  · unfold CheckedAddress
    rw [target85665]
    exact ⟨move85665, price34544⟩
  · unfold CheckedAddress
    rw [target85666]
    exact ⟨move85666, price34511⟩

end Levine.RankThreeLowCharts.Chart576
