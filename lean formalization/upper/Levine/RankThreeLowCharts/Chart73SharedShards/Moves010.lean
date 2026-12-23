import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27703 : moveTest 27703 = true := by kernel_check_true
private theorem target27703 : target (flat 27703) = 6792 := of_decide_eq_true (by kernel_check_true)

private theorem move27704 : moveTest 27704 = true := by kernel_check_true
private theorem target27704 : target (flat 27704) = 6743 := of_decide_eq_true (by kernel_check_true)

private theorem move27705 : moveTest 27705 = true := by kernel_check_true
private theorem target27705 : target (flat 27705) = 6767 := of_decide_eq_true (by kernel_check_true)

private theorem move27706 : moveTest 27706 = true := by kernel_check_true
private theorem target27706 : target (flat 27706) = 6820 := of_decide_eq_true (by kernel_check_true)

private theorem move27707 : moveTest 27707 = true := by kernel_check_true
private theorem target27707 : target (flat 27707) = 6805 := of_decide_eq_true (by kernel_check_true)

private theorem move27708 : moveTest 27708 = true := by kernel_check_true
private theorem target27708 : target (flat 27708) = 6788 := of_decide_eq_true (by kernel_check_true)

private theorem move27709 : moveTest 27709 = true := by kernel_check_true
private theorem target27709 : target (flat 27709) = 6749 := of_decide_eq_true (by kernel_check_true)

private theorem move27710 : moveTest 27710 = true := by kernel_check_true
private theorem target27710 : target (flat 27710) = 6773 := of_decide_eq_true (by kernel_check_true)

private theorem move27711 : moveTest 27711 = true := by kernel_check_true
private theorem target27711 : target (flat 27711) = 6825 := of_decide_eq_true (by kernel_check_true)

private theorem move27712 : moveTest 27712 = true := by kernel_check_true
private theorem target27712 : target (flat 27712) = 6811 := of_decide_eq_true (by kernel_check_true)

private theorem move27713 : moveTest 27713 = true := by kernel_check_true
private theorem target27713 : target (flat 27713) = 6796 := of_decide_eq_true (by kernel_check_true)

private theorem move27714 : moveTest 27714 = true := by kernel_check_true
private theorem target27714 : target (flat 27714) = 6729 := of_decide_eq_true (by kernel_check_true)

private theorem move27715 : moveTest 27715 = true := by kernel_check_true
private theorem target27715 : target (flat 27715) = 6733 := of_decide_eq_true (by kernel_check_true)

private theorem move27716 : moveTest 27716 = true := by kernel_check_true
private theorem target27716 : target (flat 27716) = 6757 := of_decide_eq_true (by kernel_check_true)

private theorem move27717 : moveTest 27717 = true := by kernel_check_true
private theorem target27717 : target (flat 27717) = 6753 := of_decide_eq_true (by kernel_check_true)

private theorem move27718 : moveTest 27718 = true := by kernel_check_true
private theorem target27718 : target (flat 27718) = 6746 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 27703 ≤ a) (hi : a < 27719) :
    CheckedAddress a := by
  have choice : a = 27703 ∨ a = 27704 ∨ a = 27705 ∨ a = 27706 ∨ a = 27707 ∨ a = 27708 ∨ a = 27709 ∨ a = 27710 ∨ a = 27711 ∨ a = 27712 ∨ a = 27713 ∨ a = 27714 ∨ a = 27715 ∨ a = 27716 ∨ a = 27717 ∨ a = 27718 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27703]
    exact ⟨move27703, price6792⟩
  · unfold CheckedAddress
    rw [target27704]
    exact ⟨move27704, price6743⟩
  · unfold CheckedAddress
    rw [target27705]
    exact ⟨move27705, price6767⟩
  · unfold CheckedAddress
    rw [target27706]
    exact ⟨move27706, price6820⟩
  · unfold CheckedAddress
    rw [target27707]
    exact ⟨move27707, price6805⟩
  · unfold CheckedAddress
    rw [target27708]
    exact ⟨move27708, price6788⟩
  · unfold CheckedAddress
    rw [target27709]
    exact ⟨move27709, price6749⟩
  · unfold CheckedAddress
    rw [target27710]
    exact ⟨move27710, price6773⟩
  · unfold CheckedAddress
    rw [target27711]
    exact ⟨move27711, price6825⟩
  · unfold CheckedAddress
    rw [target27712]
    exact ⟨move27712, price6811⟩
  · unfold CheckedAddress
    rw [target27713]
    exact ⟨move27713, price6796⟩
  · unfold CheckedAddress
    rw [target27714]
    exact ⟨move27714, price6729⟩
  · unfold CheckedAddress
    rw [target27715]
    exact ⟨move27715, price6733⟩
  · unfold CheckedAddress
    rw [target27716]
    exact ⟨move27716, price6757⟩
  · unfold CheckedAddress
    rw [target27717]
    exact ⟨move27717, price6753⟩
  · unfold CheckedAddress
    rw [target27718]
    exact ⟨move27718, price6746⟩

end Levine.RankThreeLowCharts.Chart73
