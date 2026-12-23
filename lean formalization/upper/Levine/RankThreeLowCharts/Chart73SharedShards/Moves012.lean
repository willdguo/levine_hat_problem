import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27735 : moveTest 27735 = true := by kernel_check_true
private theorem target27735 : target (flat 27735) = 6777 := of_decide_eq_true (by kernel_check_true)

private theorem move27736 : moveTest 27736 = true := by kernel_check_true
private theorem target27736 : target (flat 27736) = 6829 := of_decide_eq_true (by kernel_check_true)

private theorem move27737 : moveTest 27737 = true := by kernel_check_true
private theorem target27737 : target (flat 27737) = 6822 := of_decide_eq_true (by kernel_check_true)

private theorem move27738 : moveTest 27738 = true := by kernel_check_true
private theorem target27738 : target (flat 27738) = 6808 := of_decide_eq_true (by kernel_check_true)

private theorem move27739 : moveTest 27739 = true := by kernel_check_true
private theorem target27739 : target (flat 27739) = 6797 := of_decide_eq_true (by kernel_check_true)

private theorem move27740 : moveTest 27740 = true := by kernel_check_true
private theorem target27740 : target (flat 27740) = 6747 := of_decide_eq_true (by kernel_check_true)

private theorem move27741 : moveTest 27741 = true := by kernel_check_true
private theorem target27741 : target (flat 27741) = 6771 := of_decide_eq_true (by kernel_check_true)

private theorem move27742 : moveTest 27742 = true := by kernel_check_true
private theorem target27742 : target (flat 27742) = 6823 := of_decide_eq_true (by kernel_check_true)

private theorem move27743 : moveTest 27743 = true := by kernel_check_true
private theorem target27743 : target (flat 27743) = 6809 := of_decide_eq_true (by kernel_check_true)

private theorem move27744 : moveTest 27744 = true := by kernel_check_true
private theorem target27744 : target (flat 27744) = 6793 := of_decide_eq_true (by kernel_check_true)

private theorem move27745 : moveTest 27745 = true := by kernel_check_true
private theorem target27745 : target (flat 27745) = 6797 := of_decide_eq_true (by kernel_check_true)

private theorem move27746 : moveTest 27746 = true := by kernel_check_true
private theorem target27746 : target (flat 27746) = 6747 := of_decide_eq_true (by kernel_check_true)

private theorem move27747 : moveTest 27747 = true := by kernel_check_true
private theorem target27747 : target (flat 27747) = 6771 := of_decide_eq_true (by kernel_check_true)

private theorem move27748 : moveTest 27748 = true := by kernel_check_true
private theorem target27748 : target (flat 27748) = 6823 := of_decide_eq_true (by kernel_check_true)

private theorem move27749 : moveTest 27749 = true := by kernel_check_true
private theorem target27749 : target (flat 27749) = 6809 := of_decide_eq_true (by kernel_check_true)

private theorem move27750 : moveTest 27750 = true := by kernel_check_true
private theorem target27750 : target (flat 27750) = 6793 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 27735 ≤ a) (hi : a < 27751) :
    CheckedAddress a := by
  have choice : a = 27735 ∨ a = 27736 ∨ a = 27737 ∨ a = 27738 ∨ a = 27739 ∨ a = 27740 ∨ a = 27741 ∨ a = 27742 ∨ a = 27743 ∨ a = 27744 ∨ a = 27745 ∨ a = 27746 ∨ a = 27747 ∨ a = 27748 ∨ a = 27749 ∨ a = 27750 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27735]
    exact ⟨move27735, price6777⟩
  · unfold CheckedAddress
    rw [target27736]
    exact ⟨move27736, price6829⟩
  · unfold CheckedAddress
    rw [target27737]
    exact ⟨move27737, price6822⟩
  · unfold CheckedAddress
    rw [target27738]
    exact ⟨move27738, price6808⟩
  · unfold CheckedAddress
    rw [target27739]
    exact ⟨move27739, price6797⟩
  · unfold CheckedAddress
    rw [target27740]
    exact ⟨move27740, price6747⟩
  · unfold CheckedAddress
    rw [target27741]
    exact ⟨move27741, price6771⟩
  · unfold CheckedAddress
    rw [target27742]
    exact ⟨move27742, price6823⟩
  · unfold CheckedAddress
    rw [target27743]
    exact ⟨move27743, price6809⟩
  · unfold CheckedAddress
    rw [target27744]
    exact ⟨move27744, price6793⟩
  · unfold CheckedAddress
    rw [target27745]
    exact ⟨move27745, price6797⟩
  · unfold CheckedAddress
    rw [target27746]
    exact ⟨move27746, price6747⟩
  · unfold CheckedAddress
    rw [target27747]
    exact ⟨move27747, price6771⟩
  · unfold CheckedAddress
    rw [target27748]
    exact ⟨move27748, price6823⟩
  · unfold CheckedAddress
    rw [target27749]
    exact ⟨move27749, price6809⟩
  · unfold CheckedAddress
    rw [target27750]
    exact ⟨move27750, price6793⟩

end Levine.RankThreeLowCharts.Chart73
