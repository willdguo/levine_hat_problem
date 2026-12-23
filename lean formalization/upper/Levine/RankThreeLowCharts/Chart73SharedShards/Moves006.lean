import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27639 : moveTest 27639 = true := by kernel_check_true
private theorem target27639 : target (flat 27639) = 6826 := of_decide_eq_true (by kernel_check_true)

private theorem move27640 : moveTest 27640 = true := by kernel_check_true
private theorem target27640 : target (flat 27640) = 6812 := of_decide_eq_true (by kernel_check_true)

private theorem move27641 : moveTest 27641 = true := by kernel_check_true
private theorem target27641 : target (flat 27641) = 6737 := of_decide_eq_true (by kernel_check_true)

private theorem move27642 : moveTest 27642 = true := by kernel_check_true
private theorem target27642 : target (flat 27642) = 6761 := of_decide_eq_true (by kernel_check_true)

private theorem move27643 : moveTest 27643 = true := by kernel_check_true
private theorem target27643 : target (flat 27643) = 6815 := of_decide_eq_true (by kernel_check_true)

private theorem move27644 : moveTest 27644 = true := by kernel_check_true
private theorem target27644 : target (flat 27644) = 6800 := of_decide_eq_true (by kernel_check_true)

private theorem move27645 : moveTest 27645 = true := by kernel_check_true
private theorem target27645 : target (flat 27645) = 6781 := of_decide_eq_true (by kernel_check_true)

private theorem move27646 : moveTest 27646 = true := by kernel_check_true
private theorem target27646 : target (flat 27646) = 6726 := of_decide_eq_true (by kernel_check_true)

private theorem move27647 : moveTest 27647 = true := by kernel_check_true
private theorem target27647 : target (flat 27647) = 6730 := of_decide_eq_true (by kernel_check_true)

private theorem move27648 : moveTest 27648 = true := by kernel_check_true
private theorem target27648 : target (flat 27648) = 6754 := of_decide_eq_true (by kernel_check_true)

private theorem move27649 : moveTest 27649 = true := by kernel_check_true
private theorem target27649 : target (flat 27649) = 6750 := of_decide_eq_true (by kernel_check_true)

private theorem move27650 : moveTest 27650 = true := by kernel_check_true
private theorem target27650 : target (flat 27650) = 6734 := of_decide_eq_true (by kernel_check_true)

private theorem move27651 : moveTest 27651 = true := by kernel_check_true
private theorem target27651 : target (flat 27651) = 6758 := of_decide_eq_true (by kernel_check_true)

private theorem move27652 : moveTest 27652 = true := by kernel_check_true
private theorem target27652 : target (flat 27652) = 6774 := of_decide_eq_true (by kernel_check_true)

private theorem move27653 : moveTest 27653 = true := by kernel_check_true
private theorem target27653 : target (flat 27653) = 6826 := of_decide_eq_true (by kernel_check_true)

private theorem move27654 : moveTest 27654 = true := by kernel_check_true
private theorem target27654 : target (flat 27654) = 6812 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 27639 ≤ a) (hi : a < 27655) :
    CheckedAddress a := by
  have choice : a = 27639 ∨ a = 27640 ∨ a = 27641 ∨ a = 27642 ∨ a = 27643 ∨ a = 27644 ∨ a = 27645 ∨ a = 27646 ∨ a = 27647 ∨ a = 27648 ∨ a = 27649 ∨ a = 27650 ∨ a = 27651 ∨ a = 27652 ∨ a = 27653 ∨ a = 27654 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27639]
    exact ⟨move27639, price6826⟩
  · unfold CheckedAddress
    rw [target27640]
    exact ⟨move27640, price6812⟩
  · unfold CheckedAddress
    rw [target27641]
    exact ⟨move27641, price6737⟩
  · unfold CheckedAddress
    rw [target27642]
    exact ⟨move27642, price6761⟩
  · unfold CheckedAddress
    rw [target27643]
    exact ⟨move27643, price6815⟩
  · unfold CheckedAddress
    rw [target27644]
    exact ⟨move27644, price6800⟩
  · unfold CheckedAddress
    rw [target27645]
    exact ⟨move27645, price6781⟩
  · unfold CheckedAddress
    rw [target27646]
    exact ⟨move27646, price6726⟩
  · unfold CheckedAddress
    rw [target27647]
    exact ⟨move27647, price6730⟩
  · unfold CheckedAddress
    rw [target27648]
    exact ⟨move27648, price6754⟩
  · unfold CheckedAddress
    rw [target27649]
    exact ⟨move27649, price6750⟩
  · unfold CheckedAddress
    rw [target27650]
    exact ⟨move27650, price6734⟩
  · unfold CheckedAddress
    rw [target27651]
    exact ⟨move27651, price6758⟩
  · unfold CheckedAddress
    rw [target27652]
    exact ⟨move27652, price6774⟩
  · unfold CheckedAddress
    rw [target27653]
    exact ⟨move27653, price6826⟩
  · unfold CheckedAddress
    rw [target27654]
    exact ⟨move27654, price6812⟩

end Levine.RankThreeLowCharts.Chart73
