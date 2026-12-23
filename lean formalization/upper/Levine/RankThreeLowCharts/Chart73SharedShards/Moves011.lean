import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27719 : moveTest 27719 = true := by kernel_check_true
private theorem target27719 : target (flat 27719) = 6770 := of_decide_eq_true (by kernel_check_true)

private theorem move27720 : moveTest 27720 = true := by kernel_check_true
private theorem target27720 : target (flat 27720) = 6777 := of_decide_eq_true (by kernel_check_true)

private theorem move27721 : moveTest 27721 = true := by kernel_check_true
private theorem target27721 : target (flat 27721) = 6829 := of_decide_eq_true (by kernel_check_true)

private theorem move27722 : moveTest 27722 = true := by kernel_check_true
private theorem target27722 : target (flat 27722) = 6822 := of_decide_eq_true (by kernel_check_true)

private theorem move27723 : moveTest 27723 = true := by kernel_check_true
private theorem target27723 : target (flat 27723) = 6808 := of_decide_eq_true (by kernel_check_true)

private theorem move27724 : moveTest 27724 = true := by kernel_check_true
private theorem target27724 : target (flat 27724) = 6749 := of_decide_eq_true (by kernel_check_true)

private theorem move27725 : moveTest 27725 = true := by kernel_check_true
private theorem target27725 : target (flat 27725) = 6773 := of_decide_eq_true (by kernel_check_true)

private theorem move27726 : moveTest 27726 = true := by kernel_check_true
private theorem target27726 : target (flat 27726) = 6825 := of_decide_eq_true (by kernel_check_true)

private theorem move27727 : moveTest 27727 = true := by kernel_check_true
private theorem target27727 : target (flat 27727) = 6811 := of_decide_eq_true (by kernel_check_true)

private theorem move27728 : moveTest 27728 = true := by kernel_check_true
private theorem target27728 : target (flat 27728) = 6796 := of_decide_eq_true (by kernel_check_true)

private theorem move27729 : moveTest 27729 = true := by kernel_check_true
private theorem target27729 : target (flat 27729) = 6729 := of_decide_eq_true (by kernel_check_true)

private theorem move27730 : moveTest 27730 = true := by kernel_check_true
private theorem target27730 : target (flat 27730) = 6733 := of_decide_eq_true (by kernel_check_true)

private theorem move27731 : moveTest 27731 = true := by kernel_check_true
private theorem target27731 : target (flat 27731) = 6757 := of_decide_eq_true (by kernel_check_true)

private theorem move27732 : moveTest 27732 = true := by kernel_check_true
private theorem target27732 : target (flat 27732) = 6753 := of_decide_eq_true (by kernel_check_true)

private theorem move27733 : moveTest 27733 = true := by kernel_check_true
private theorem target27733 : target (flat 27733) = 6746 := of_decide_eq_true (by kernel_check_true)

private theorem move27734 : moveTest 27734 = true := by kernel_check_true
private theorem target27734 : target (flat 27734) = 6770 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 27719 ≤ a) (hi : a < 27735) :
    CheckedAddress a := by
  have choice : a = 27719 ∨ a = 27720 ∨ a = 27721 ∨ a = 27722 ∨ a = 27723 ∨ a = 27724 ∨ a = 27725 ∨ a = 27726 ∨ a = 27727 ∨ a = 27728 ∨ a = 27729 ∨ a = 27730 ∨ a = 27731 ∨ a = 27732 ∨ a = 27733 ∨ a = 27734 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27719]
    exact ⟨move27719, price6770⟩
  · unfold CheckedAddress
    rw [target27720]
    exact ⟨move27720, price6777⟩
  · unfold CheckedAddress
    rw [target27721]
    exact ⟨move27721, price6829⟩
  · unfold CheckedAddress
    rw [target27722]
    exact ⟨move27722, price6822⟩
  · unfold CheckedAddress
    rw [target27723]
    exact ⟨move27723, price6808⟩
  · unfold CheckedAddress
    rw [target27724]
    exact ⟨move27724, price6749⟩
  · unfold CheckedAddress
    rw [target27725]
    exact ⟨move27725, price6773⟩
  · unfold CheckedAddress
    rw [target27726]
    exact ⟨move27726, price6825⟩
  · unfold CheckedAddress
    rw [target27727]
    exact ⟨move27727, price6811⟩
  · unfold CheckedAddress
    rw [target27728]
    exact ⟨move27728, price6796⟩
  · unfold CheckedAddress
    rw [target27729]
    exact ⟨move27729, price6729⟩
  · unfold CheckedAddress
    rw [target27730]
    exact ⟨move27730, price6733⟩
  · unfold CheckedAddress
    rw [target27731]
    exact ⟨move27731, price6757⟩
  · unfold CheckedAddress
    rw [target27732]
    exact ⟨move27732, price6753⟩
  · unfold CheckedAddress
    rw [target27733]
    exact ⟨move27733, price6746⟩
  · unfold CheckedAddress
    rw [target27734]
    exact ⟨move27734, price6770⟩

end Levine.RankThreeLowCharts.Chart73
