import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27559 : moveTest 27559 = true := by kernel_check_true
private theorem target27559 : target (flat 27559) = 6760 := of_decide_eq_true (by kernel_check_true)

private theorem move27560 : moveTest 27560 = true := by kernel_check_true
private theorem target27560 : target (flat 27560) = 6814 := of_decide_eq_true (by kernel_check_true)

private theorem move27561 : moveTest 27561 = true := by kernel_check_true
private theorem target27561 : target (flat 27561) = 6799 := of_decide_eq_true (by kernel_check_true)

private theorem move27562 : moveTest 27562 = true := by kernel_check_true
private theorem target27562 : target (flat 27562) = 6779 := of_decide_eq_true (by kernel_check_true)

private theorem move27563 : moveTest 27563 = true := by kernel_check_true
private theorem target27563 : target (flat 27563) = 6780 := of_decide_eq_true (by kernel_check_true)

private theorem move27564 : moveTest 27564 = true := by kernel_check_true
private theorem target27564 : target (flat 27564) = 6780 := of_decide_eq_true (by kernel_check_true)

private theorem move27565 : moveTest 27565 = true := by kernel_check_true
private theorem target27565 : target (flat 27565) = 6744 := of_decide_eq_true (by kernel_check_true)

private theorem move27566 : moveTest 27566 = true := by kernel_check_true
private theorem target27566 : target (flat 27566) = 6768 := of_decide_eq_true (by kernel_check_true)

private theorem move27567 : moveTest 27567 = true := by kernel_check_true
private theorem target27567 : target (flat 27567) = 6806 := of_decide_eq_true (by kernel_check_true)

private theorem move27568 : moveTest 27568 = true := by kernel_check_true
private theorem target27568 : target (flat 27568) = 6789 := of_decide_eq_true (by kernel_check_true)

private theorem move27569 : moveTest 27569 = true := by kernel_check_true
private theorem target27569 : target (flat 27569) = 6744 := of_decide_eq_true (by kernel_check_true)

private theorem move27570 : moveTest 27570 = true := by kernel_check_true
private theorem target27570 : target (flat 27570) = 6768 := of_decide_eq_true (by kernel_check_true)

private theorem move27571 : moveTest 27571 = true := by kernel_check_true
private theorem target27571 : target (flat 27571) = 6806 := of_decide_eq_true (by kernel_check_true)

private theorem move27572 : moveTest 27572 = true := by kernel_check_true
private theorem target27572 : target (flat 27572) = 6789 := of_decide_eq_true (by kernel_check_true)

private theorem move27573 : moveTest 27573 = true := by kernel_check_true
private theorem target27573 : target (flat 27573) = 6790 := of_decide_eq_true (by kernel_check_true)

private theorem move27574 : moveTest 27574 = true := by kernel_check_true
private theorem target27574 : target (flat 27574) = 6790 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 27559 ≤ a) (hi : a < 27575) :
    CheckedAddress a := by
  have choice : a = 27559 ∨ a = 27560 ∨ a = 27561 ∨ a = 27562 ∨ a = 27563 ∨ a = 27564 ∨ a = 27565 ∨ a = 27566 ∨ a = 27567 ∨ a = 27568 ∨ a = 27569 ∨ a = 27570 ∨ a = 27571 ∨ a = 27572 ∨ a = 27573 ∨ a = 27574 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27559]
    exact ⟨move27559, price6760⟩
  · unfold CheckedAddress
    rw [target27560]
    exact ⟨move27560, price6814⟩
  · unfold CheckedAddress
    rw [target27561]
    exact ⟨move27561, price6799⟩
  · unfold CheckedAddress
    rw [target27562]
    exact ⟨move27562, price6779⟩
  · unfold CheckedAddress
    rw [target27563]
    exact ⟨move27563, price6780⟩
  · unfold CheckedAddress
    rw [target27564]
    exact ⟨move27564, price6780⟩
  · unfold CheckedAddress
    rw [target27565]
    exact ⟨move27565, price6744⟩
  · unfold CheckedAddress
    rw [target27566]
    exact ⟨move27566, price6768⟩
  · unfold CheckedAddress
    rw [target27567]
    exact ⟨move27567, price6806⟩
  · unfold CheckedAddress
    rw [target27568]
    exact ⟨move27568, price6789⟩
  · unfold CheckedAddress
    rw [target27569]
    exact ⟨move27569, price6744⟩
  · unfold CheckedAddress
    rw [target27570]
    exact ⟨move27570, price6768⟩
  · unfold CheckedAddress
    rw [target27571]
    exact ⟨move27571, price6806⟩
  · unfold CheckedAddress
    rw [target27572]
    exact ⟨move27572, price6789⟩
  · unfold CheckedAddress
    rw [target27573]
    exact ⟨move27573, price6790⟩
  · unfold CheckedAddress
    rw [target27574]
    exact ⟨move27574, price6790⟩

end Levine.RankThreeLowCharts.Chart73
