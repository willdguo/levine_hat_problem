import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109053 : moveTest 109053 = true := by kernel_check_true
private theorem target109053 : target (flat 109053) = 45806 := of_decide_eq_true (by kernel_check_true)

private theorem move109054 : moveTest 109054 = true := by kernel_check_true
private theorem target109054 : target (flat 109054) = 45793 := of_decide_eq_true (by kernel_check_true)

private theorem move109055 : moveTest 109055 = true := by kernel_check_true
private theorem target109055 : target (flat 109055) = 45831 := of_decide_eq_true (by kernel_check_true)

private theorem move109056 : moveTest 109056 = true := by kernel_check_true
private theorem target109056 : target (flat 109056) = 45808 := of_decide_eq_true (by kernel_check_true)

private theorem move109057 : moveTest 109057 = true := by kernel_check_true
private theorem target109057 : target (flat 109057) = 45809 := of_decide_eq_true (by kernel_check_true)

private theorem move109058 : moveTest 109058 = true := by kernel_check_true
private theorem target109058 : target (flat 109058) = 45804 := of_decide_eq_true (by kernel_check_true)

private theorem move109059 : moveTest 109059 = true := by kernel_check_true
private theorem target109059 : target (flat 109059) = 45805 := of_decide_eq_true (by kernel_check_true)

private theorem move109060 : moveTest 109060 = true := by kernel_check_true
private theorem target109060 : target (flat 109060) = 45803 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 109053 ≤ a) (hi : a < 109061) :
    CheckedAddress a := by
  have choice : a = 109053 ∨ a = 109054 ∨ a = 109055 ∨ a = 109056 ∨ a = 109057 ∨ a = 109058 ∨ a = 109059 ∨ a = 109060 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109053]
    exact ⟨move109053, price45806⟩
  · unfold CheckedAddress
    rw [target109054]
    exact ⟨move109054, price45793⟩
  · unfold CheckedAddress
    rw [target109055]
    exact ⟨move109055, price45831⟩
  · unfold CheckedAddress
    rw [target109056]
    exact ⟨move109056, price45808⟩
  · unfold CheckedAddress
    rw [target109057]
    exact ⟨move109057, price45809⟩
  · unfold CheckedAddress
    rw [target109058]
    exact ⟨move109058, price45804⟩
  · unfold CheckedAddress
    rw [target109059]
    exact ⟨move109059, price45805⟩
  · unfold CheckedAddress
    rw [target109060]
    exact ⟨move109060, price45803⟩

end Levine.RankThreeLowCharts.Chart1092
