import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89735 : moveTest 89735 = true := by kernel_check_true
private theorem target89735 : target (flat 89735) = 36731 := of_decide_eq_true (by kernel_check_true)

private theorem move89736 : moveTest 89736 = true := by kernel_check_true
private theorem target89736 : target (flat 89736) = 36703 := of_decide_eq_true (by kernel_check_true)

private theorem move89737 : moveTest 89737 = true := by kernel_check_true
private theorem target89737 : target (flat 89737) = 36725 := of_decide_eq_true (by kernel_check_true)

private theorem move89738 : moveTest 89738 = true := by kernel_check_true
private theorem target89738 : target (flat 89738) = 36726 := of_decide_eq_true (by kernel_check_true)

private theorem move89739 : moveTest 89739 = true := by kernel_check_true
private theorem target89739 : target (flat 89739) = 36727 := of_decide_eq_true (by kernel_check_true)

private theorem move89740 : moveTest 89740 = true := by kernel_check_true
private theorem target89740 : target (flat 89740) = 36734 := of_decide_eq_true (by kernel_check_true)

private theorem move89741 : moveTest 89741 = true := by kernel_check_true
private theorem target89741 : target (flat 89741) = 36733 := of_decide_eq_true (by kernel_check_true)

private theorem move89742 : moveTest 89742 = true := by kernel_check_true
private theorem target89742 : target (flat 89742) = 36734 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 89735 ≤ a) (hi : a < 89743) :
    CheckedAddress a := by
  have choice : a = 89735 ∨ a = 89736 ∨ a = 89737 ∨ a = 89738 ∨ a = 89739 ∨ a = 89740 ∨ a = 89741 ∨ a = 89742 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89735]
    exact ⟨move89735, price36731⟩
  · unfold CheckedAddress
    rw [target89736]
    exact ⟨move89736, price36703⟩
  · unfold CheckedAddress
    rw [target89737]
    exact ⟨move89737, price36725⟩
  · unfold CheckedAddress
    rw [target89738]
    exact ⟨move89738, price36726⟩
  · unfold CheckedAddress
    rw [target89739]
    exact ⟨move89739, price36727⟩
  · unfold CheckedAddress
    rw [target89740]
    exact ⟨move89740, price36734⟩
  · unfold CheckedAddress
    rw [target89741]
    exact ⟨move89741, price36733⟩
  · unfold CheckedAddress
    rw [target89742]
    exact ⟨move89742, price36734⟩

end Levine.RankThreeLowCharts.Chart664
