import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85683 : moveTest 85683 = true := by kernel_check_true
private theorem target85683 : target (flat 85683) = 34509 := of_decide_eq_true (by kernel_check_true)

private theorem move85684 : moveTest 85684 = true := by kernel_check_true
private theorem target85684 : target (flat 85684) = 34554 := of_decide_eq_true (by kernel_check_true)

private theorem move85685 : moveTest 85685 = true := by kernel_check_true
private theorem target85685 : target (flat 85685) = 34553 := of_decide_eq_true (by kernel_check_true)

private theorem move85686 : moveTest 85686 = true := by kernel_check_true
private theorem target85686 : target (flat 85686) = 34540 := of_decide_eq_true (by kernel_check_true)

private theorem move85687 : moveTest 85687 = true := by kernel_check_true
private theorem target85687 : target (flat 85687) = 34508 := of_decide_eq_true (by kernel_check_true)

private theorem move85688 : moveTest 85688 = true := by kernel_check_true
private theorem target85688 : target (flat 85688) = 34556 := of_decide_eq_true (by kernel_check_true)

private theorem move85689 : moveTest 85689 = true := by kernel_check_true
private theorem target85689 : target (flat 85689) = 34541 := of_decide_eq_true (by kernel_check_true)

private theorem move85690 : moveTest 85690 = true := by kernel_check_true
private theorem target85690 : target (flat 85690) = 34492 := of_decide_eq_true (by kernel_check_true)

private theorem move85691 : moveTest 85691 = true := by kernel_check_true
private theorem target85691 : target (flat 85691) = 34493 := of_decide_eq_true (by kernel_check_true)

private theorem move85692 : moveTest 85692 = true := by kernel_check_true
private theorem target85692 : target (flat 85692) = 34555 := of_decide_eq_true (by kernel_check_true)

private theorem move85693 : moveTest 85693 = true := by kernel_check_true
private theorem target85693 : target (flat 85693) = 34500 := of_decide_eq_true (by kernel_check_true)

private theorem move85694 : moveTest 85694 = true := by kernel_check_true
private theorem target85694 : target (flat 85694) = 34529 := of_decide_eq_true (by kernel_check_true)

private theorem move85695 : moveTest 85695 = true := by kernel_check_true
private theorem target85695 : target (flat 85695) = 34523 := of_decide_eq_true (by kernel_check_true)

private theorem move85696 : moveTest 85696 = true := by kernel_check_true
private theorem target85696 : target (flat 85696) = 34501 := of_decide_eq_true (by kernel_check_true)

private theorem move85697 : moveTest 85697 = true := by kernel_check_true
private theorem target85697 : target (flat 85697) = 34524 := of_decide_eq_true (by kernel_check_true)

private theorem move85698 : moveTest 85698 = true := by kernel_check_true
private theorem target85698 : target (flat 85698) = 34530 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 85683 ≤ a) (hi : a < 85699) :
    CheckedAddress a := by
  have choice : a = 85683 ∨ a = 85684 ∨ a = 85685 ∨ a = 85686 ∨ a = 85687 ∨ a = 85688 ∨ a = 85689 ∨ a = 85690 ∨ a = 85691 ∨ a = 85692 ∨ a = 85693 ∨ a = 85694 ∨ a = 85695 ∨ a = 85696 ∨ a = 85697 ∨ a = 85698 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85683]
    exact ⟨move85683, price34509⟩
  · unfold CheckedAddress
    rw [target85684]
    exact ⟨move85684, price34554⟩
  · unfold CheckedAddress
    rw [target85685]
    exact ⟨move85685, price34553⟩
  · unfold CheckedAddress
    rw [target85686]
    exact ⟨move85686, price34540⟩
  · unfold CheckedAddress
    rw [target85687]
    exact ⟨move85687, price34508⟩
  · unfold CheckedAddress
    rw [target85688]
    exact ⟨move85688, price34556⟩
  · unfold CheckedAddress
    rw [target85689]
    exact ⟨move85689, price34541⟩
  · unfold CheckedAddress
    rw [target85690]
    exact ⟨move85690, price34492⟩
  · unfold CheckedAddress
    rw [target85691]
    exact ⟨move85691, price34493⟩
  · unfold CheckedAddress
    rw [target85692]
    exact ⟨move85692, price34555⟩
  · unfold CheckedAddress
    rw [target85693]
    exact ⟨move85693, price34500⟩
  · unfold CheckedAddress
    rw [target85694]
    exact ⟨move85694, price34529⟩
  · unfold CheckedAddress
    rw [target85695]
    exact ⟨move85695, price34523⟩
  · unfold CheckedAddress
    rw [target85696]
    exact ⟨move85696, price34501⟩
  · unfold CheckedAddress
    rw [target85697]
    exact ⟨move85697, price34524⟩
  · unfold CheckedAddress
    rw [target85698]
    exact ⟨move85698, price34530⟩

end Levine.RankThreeLowCharts.Chart576
