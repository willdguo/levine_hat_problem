import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89703 : moveTest 89703 = true := by kernel_check_true
private theorem target89703 : target (flat 89703) = 36706 := of_decide_eq_true (by kernel_check_true)

private theorem move89704 : moveTest 89704 = true := by kernel_check_true
private theorem target89704 : target (flat 89704) = 36707 := of_decide_eq_true (by kernel_check_true)

private theorem move89705 : moveTest 89705 = true := by kernel_check_true
private theorem target89705 : target (flat 89705) = 36741 := of_decide_eq_true (by kernel_check_true)

private theorem move89706 : moveTest 89706 = true := by kernel_check_true
private theorem target89706 : target (flat 89706) = 36717 := of_decide_eq_true (by kernel_check_true)

private theorem move89707 : moveTest 89707 = true := by kernel_check_true
private theorem target89707 : target (flat 89707) = 36746 := of_decide_eq_true (by kernel_check_true)

private theorem move89708 : moveTest 89708 = true := by kernel_check_true
private theorem target89708 : target (flat 89708) = 36736 := of_decide_eq_true (by kernel_check_true)

private theorem move89709 : moveTest 89709 = true := by kernel_check_true
private theorem target89709 : target (flat 89709) = 36699 := of_decide_eq_true (by kernel_check_true)

private theorem move89710 : moveTest 89710 = true := by kernel_check_true
private theorem target89710 : target (flat 89710) = 36721 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 89703 ≤ a) (hi : a < 89711) :
    CheckedAddress a := by
  have choice : a = 89703 ∨ a = 89704 ∨ a = 89705 ∨ a = 89706 ∨ a = 89707 ∨ a = 89708 ∨ a = 89709 ∨ a = 89710 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89703]
    exact ⟨move89703, price36706⟩
  · unfold CheckedAddress
    rw [target89704]
    exact ⟨move89704, price36707⟩
  · unfold CheckedAddress
    rw [target89705]
    exact ⟨move89705, price36741⟩
  · unfold CheckedAddress
    rw [target89706]
    exact ⟨move89706, price36717⟩
  · unfold CheckedAddress
    rw [target89707]
    exact ⟨move89707, price36746⟩
  · unfold CheckedAddress
    rw [target89708]
    exact ⟨move89708, price36736⟩
  · unfold CheckedAddress
    rw [target89709]
    exact ⟨move89709, price36699⟩
  · unfold CheckedAddress
    rw [target89710]
    exact ⟨move89710, price36721⟩

end Levine.RankThreeLowCharts.Chart664
