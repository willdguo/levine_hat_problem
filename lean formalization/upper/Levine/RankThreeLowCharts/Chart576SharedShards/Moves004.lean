import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices007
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

private theorem move85667 : moveTest 85667 = true := by kernel_check_true
private theorem target85667 : target (flat 85667) = 34542 := of_decide_eq_true (by kernel_check_true)

private theorem move85668 : moveTest 85668 = true := by kernel_check_true
private theorem target85668 : target (flat 85668) = 34543 := of_decide_eq_true (by kernel_check_true)

private theorem move85669 : moveTest 85669 = true := by kernel_check_true
private theorem target85669 : target (flat 85669) = 34510 := of_decide_eq_true (by kernel_check_true)

private theorem move85670 : moveTest 85670 = true := by kernel_check_true
private theorem target85670 : target (flat 85670) = 34544 := of_decide_eq_true (by kernel_check_true)

private theorem move85671 : moveTest 85671 = true := by kernel_check_true
private theorem target85671 : target (flat 85671) = 34494 := of_decide_eq_true (by kernel_check_true)

private theorem move85672 : moveTest 85672 = true := by kernel_check_true
private theorem target85672 : target (flat 85672) = 34495 := of_decide_eq_true (by kernel_check_true)

private theorem move85673 : moveTest 85673 = true := by kernel_check_true
private theorem target85673 : target (flat 85673) = 34552 := of_decide_eq_true (by kernel_check_true)

private theorem move85674 : moveTest 85674 = true := by kernel_check_true
private theorem target85674 : target (flat 85674) = 34545 := of_decide_eq_true (by kernel_check_true)

private theorem move85675 : moveTest 85675 = true := by kernel_check_true
private theorem target85675 : target (flat 85675) = 34509 := of_decide_eq_true (by kernel_check_true)

private theorem move85676 : moveTest 85676 = true := by kernel_check_true
private theorem target85676 : target (flat 85676) = 34540 := of_decide_eq_true (by kernel_check_true)

private theorem move85677 : moveTest 85677 = true := by kernel_check_true
private theorem target85677 : target (flat 85677) = 34553 := of_decide_eq_true (by kernel_check_true)

private theorem move85678 : moveTest 85678 = true := by kernel_check_true
private theorem target85678 : target (flat 85678) = 34554 := of_decide_eq_true (by kernel_check_true)

private theorem move85679 : moveTest 85679 = true := by kernel_check_true
private theorem target85679 : target (flat 85679) = 34508 := of_decide_eq_true (by kernel_check_true)

private theorem move85680 : moveTest 85680 = true := by kernel_check_true
private theorem target85680 : target (flat 85680) = 34555 := of_decide_eq_true (by kernel_check_true)

private theorem move85681 : moveTest 85681 = true := by kernel_check_true
private theorem target85681 : target (flat 85681) = 34541 := of_decide_eq_true (by kernel_check_true)

private theorem move85682 : moveTest 85682 = true := by kernel_check_true
private theorem target85682 : target (flat 85682) = 34556 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 85667 ≤ a) (hi : a < 85683) :
    CheckedAddress a := by
  have choice : a = 85667 ∨ a = 85668 ∨ a = 85669 ∨ a = 85670 ∨ a = 85671 ∨ a = 85672 ∨ a = 85673 ∨ a = 85674 ∨ a = 85675 ∨ a = 85676 ∨ a = 85677 ∨ a = 85678 ∨ a = 85679 ∨ a = 85680 ∨ a = 85681 ∨ a = 85682 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85667]
    exact ⟨move85667, price34542⟩
  · unfold CheckedAddress
    rw [target85668]
    exact ⟨move85668, price34543⟩
  · unfold CheckedAddress
    rw [target85669]
    exact ⟨move85669, price34510⟩
  · unfold CheckedAddress
    rw [target85670]
    exact ⟨move85670, price34544⟩
  · unfold CheckedAddress
    rw [target85671]
    exact ⟨move85671, price34494⟩
  · unfold CheckedAddress
    rw [target85672]
    exact ⟨move85672, price34495⟩
  · unfold CheckedAddress
    rw [target85673]
    exact ⟨move85673, price34552⟩
  · unfold CheckedAddress
    rw [target85674]
    exact ⟨move85674, price34545⟩
  · unfold CheckedAddress
    rw [target85675]
    exact ⟨move85675, price34509⟩
  · unfold CheckedAddress
    rw [target85676]
    exact ⟨move85676, price34540⟩
  · unfold CheckedAddress
    rw [target85677]
    exact ⟨move85677, price34553⟩
  · unfold CheckedAddress
    rw [target85678]
    exact ⟨move85678, price34554⟩
  · unfold CheckedAddress
    rw [target85679]
    exact ⟨move85679, price34508⟩
  · unfold CheckedAddress
    rw [target85680]
    exact ⟨move85680, price34555⟩
  · unfold CheckedAddress
    rw [target85681]
    exact ⟨move85681, price34541⟩
  · unfold CheckedAddress
    rw [target85682]
    exact ⟨move85682, price34556⟩

end Levine.RankThreeLowCharts.Chart576
