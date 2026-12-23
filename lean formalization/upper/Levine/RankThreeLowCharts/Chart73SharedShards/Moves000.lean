import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27543 : moveTest 27543 = true := by kernel_check_true
private theorem target27543 : target (flat 27543) = 6740 := of_decide_eq_true (by kernel_check_true)

private theorem move27544 : moveTest 27544 = true := by kernel_check_true
private theorem target27544 : target (flat 27544) = 6764 := of_decide_eq_true (by kernel_check_true)

private theorem move27545 : moveTest 27545 = true := by kernel_check_true
private theorem target27545 : target (flat 27545) = 6802 := of_decide_eq_true (by kernel_check_true)

private theorem move27546 : moveTest 27546 = true := by kernel_check_true
private theorem target27546 : target (flat 27546) = 6784 := of_decide_eq_true (by kernel_check_true)

private theorem move27547 : moveTest 27547 = true := by kernel_check_true
private theorem target27547 : target (flat 27547) = 6740 := of_decide_eq_true (by kernel_check_true)

private theorem move27548 : moveTest 27548 = true := by kernel_check_true
private theorem target27548 : target (flat 27548) = 6764 := of_decide_eq_true (by kernel_check_true)

private theorem move27549 : moveTest 27549 = true := by kernel_check_true
private theorem target27549 : target (flat 27549) = 6802 := of_decide_eq_true (by kernel_check_true)

private theorem move27550 : moveTest 27550 = true := by kernel_check_true
private theorem target27550 : target (flat 27550) = 6784 := of_decide_eq_true (by kernel_check_true)

private theorem move27551 : moveTest 27551 = true := by kernel_check_true
private theorem target27551 : target (flat 27551) = 6785 := of_decide_eq_true (by kernel_check_true)

private theorem move27552 : moveTest 27552 = true := by kernel_check_true
private theorem target27552 : target (flat 27552) = 6785 := of_decide_eq_true (by kernel_check_true)

private theorem move27553 : moveTest 27553 = true := by kernel_check_true
private theorem target27553 : target (flat 27553) = 6736 := of_decide_eq_true (by kernel_check_true)

private theorem move27554 : moveTest 27554 = true := by kernel_check_true
private theorem target27554 : target (flat 27554) = 6760 := of_decide_eq_true (by kernel_check_true)

private theorem move27555 : moveTest 27555 = true := by kernel_check_true
private theorem target27555 : target (flat 27555) = 6814 := of_decide_eq_true (by kernel_check_true)

private theorem move27556 : moveTest 27556 = true := by kernel_check_true
private theorem target27556 : target (flat 27556) = 6799 := of_decide_eq_true (by kernel_check_true)

private theorem move27557 : moveTest 27557 = true := by kernel_check_true
private theorem target27557 : target (flat 27557) = 6779 := of_decide_eq_true (by kernel_check_true)

private theorem move27558 : moveTest 27558 = true := by kernel_check_true
private theorem target27558 : target (flat 27558) = 6736 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 27543 ≤ a) (hi : a < 27559) :
    CheckedAddress a := by
  have choice : a = 27543 ∨ a = 27544 ∨ a = 27545 ∨ a = 27546 ∨ a = 27547 ∨ a = 27548 ∨ a = 27549 ∨ a = 27550 ∨ a = 27551 ∨ a = 27552 ∨ a = 27553 ∨ a = 27554 ∨ a = 27555 ∨ a = 27556 ∨ a = 27557 ∨ a = 27558 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27543]
    exact ⟨move27543, price6740⟩
  · unfold CheckedAddress
    rw [target27544]
    exact ⟨move27544, price6764⟩
  · unfold CheckedAddress
    rw [target27545]
    exact ⟨move27545, price6802⟩
  · unfold CheckedAddress
    rw [target27546]
    exact ⟨move27546, price6784⟩
  · unfold CheckedAddress
    rw [target27547]
    exact ⟨move27547, price6740⟩
  · unfold CheckedAddress
    rw [target27548]
    exact ⟨move27548, price6764⟩
  · unfold CheckedAddress
    rw [target27549]
    exact ⟨move27549, price6802⟩
  · unfold CheckedAddress
    rw [target27550]
    exact ⟨move27550, price6784⟩
  · unfold CheckedAddress
    rw [target27551]
    exact ⟨move27551, price6785⟩
  · unfold CheckedAddress
    rw [target27552]
    exact ⟨move27552, price6785⟩
  · unfold CheckedAddress
    rw [target27553]
    exact ⟨move27553, price6736⟩
  · unfold CheckedAddress
    rw [target27554]
    exact ⟨move27554, price6760⟩
  · unfold CheckedAddress
    rw [target27555]
    exact ⟨move27555, price6814⟩
  · unfold CheckedAddress
    rw [target27556]
    exact ⟨move27556, price6799⟩
  · unfold CheckedAddress
    rw [target27557]
    exact ⟨move27557, price6779⟩
  · unfold CheckedAddress
    rw [target27558]
    exact ⟨move27558, price6736⟩

end Levine.RankThreeLowCharts.Chart73
