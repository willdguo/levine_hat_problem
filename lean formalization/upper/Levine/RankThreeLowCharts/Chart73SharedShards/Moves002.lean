import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27575 : moveTest 27575 = true := by kernel_check_true
private theorem target27575 : target (flat 27575) = 6748 := of_decide_eq_true (by kernel_check_true)

private theorem move27576 : moveTest 27576 = true := by kernel_check_true
private theorem target27576 : target (flat 27576) = 6772 := of_decide_eq_true (by kernel_check_true)

private theorem move27577 : moveTest 27577 = true := by kernel_check_true
private theorem target27577 : target (flat 27577) = 6824 := of_decide_eq_true (by kernel_check_true)

private theorem move27578 : moveTest 27578 = true := by kernel_check_true
private theorem target27578 : target (flat 27578) = 6810 := of_decide_eq_true (by kernel_check_true)

private theorem move27579 : moveTest 27579 = true := by kernel_check_true
private theorem target27579 : target (flat 27579) = 6794 := of_decide_eq_true (by kernel_check_true)

private theorem move27580 : moveTest 27580 = true := by kernel_check_true
private theorem target27580 : target (flat 27580) = 6748 := of_decide_eq_true (by kernel_check_true)

private theorem move27581 : moveTest 27581 = true := by kernel_check_true
private theorem target27581 : target (flat 27581) = 6772 := of_decide_eq_true (by kernel_check_true)

private theorem move27582 : moveTest 27582 = true := by kernel_check_true
private theorem target27582 : target (flat 27582) = 6824 := of_decide_eq_true (by kernel_check_true)

private theorem move27583 : moveTest 27583 = true := by kernel_check_true
private theorem target27583 : target (flat 27583) = 6810 := of_decide_eq_true (by kernel_check_true)

private theorem move27584 : moveTest 27584 = true := by kernel_check_true
private theorem target27584 : target (flat 27584) = 6794 := of_decide_eq_true (by kernel_check_true)

private theorem move27585 : moveTest 27585 = true := by kernel_check_true
private theorem target27585 : target (flat 27585) = 6795 := of_decide_eq_true (by kernel_check_true)

private theorem move27586 : moveTest 27586 = true := by kernel_check_true
private theorem target27586 : target (flat 27586) = 6795 := of_decide_eq_true (by kernel_check_true)

private theorem move27587 : moveTest 27587 = true := by kernel_check_true
private theorem target27587 : target (flat 27587) = 6741 := of_decide_eq_true (by kernel_check_true)

private theorem move27588 : moveTest 27588 = true := by kernel_check_true
private theorem target27588 : target (flat 27588) = 6765 := of_decide_eq_true (by kernel_check_true)

private theorem move27589 : moveTest 27589 = true := by kernel_check_true
private theorem target27589 : target (flat 27589) = 6818 := of_decide_eq_true (by kernel_check_true)

private theorem move27590 : moveTest 27590 = true := by kernel_check_true
private theorem target27590 : target (flat 27590) = 6803 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 27575 ≤ a) (hi : a < 27591) :
    CheckedAddress a := by
  have choice : a = 27575 ∨ a = 27576 ∨ a = 27577 ∨ a = 27578 ∨ a = 27579 ∨ a = 27580 ∨ a = 27581 ∨ a = 27582 ∨ a = 27583 ∨ a = 27584 ∨ a = 27585 ∨ a = 27586 ∨ a = 27587 ∨ a = 27588 ∨ a = 27589 ∨ a = 27590 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27575]
    exact ⟨move27575, price6748⟩
  · unfold CheckedAddress
    rw [target27576]
    exact ⟨move27576, price6772⟩
  · unfold CheckedAddress
    rw [target27577]
    exact ⟨move27577, price6824⟩
  · unfold CheckedAddress
    rw [target27578]
    exact ⟨move27578, price6810⟩
  · unfold CheckedAddress
    rw [target27579]
    exact ⟨move27579, price6794⟩
  · unfold CheckedAddress
    rw [target27580]
    exact ⟨move27580, price6748⟩
  · unfold CheckedAddress
    rw [target27581]
    exact ⟨move27581, price6772⟩
  · unfold CheckedAddress
    rw [target27582]
    exact ⟨move27582, price6824⟩
  · unfold CheckedAddress
    rw [target27583]
    exact ⟨move27583, price6810⟩
  · unfold CheckedAddress
    rw [target27584]
    exact ⟨move27584, price6794⟩
  · unfold CheckedAddress
    rw [target27585]
    exact ⟨move27585, price6795⟩
  · unfold CheckedAddress
    rw [target27586]
    exact ⟨move27586, price6795⟩
  · unfold CheckedAddress
    rw [target27587]
    exact ⟨move27587, price6741⟩
  · unfold CheckedAddress
    rw [target27588]
    exact ⟨move27588, price6765⟩
  · unfold CheckedAddress
    rw [target27589]
    exact ⟨move27589, price6818⟩
  · unfold CheckedAddress
    rw [target27590]
    exact ⟨move27590, price6803⟩

end Levine.RankThreeLowCharts.Chart73
