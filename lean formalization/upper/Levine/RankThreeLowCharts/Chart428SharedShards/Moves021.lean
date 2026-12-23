import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68163 : moveTest 68163 = true := by kernel_check_true
private theorem target68163 : target (flat 68163) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68164 : moveTest 68164 = true := by kernel_check_true
private theorem target68164 : target (flat 68164) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68165 : moveTest 68165 = true := by kernel_check_true
private theorem target68165 : target (flat 68165) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68166 : moveTest 68166 = true := by kernel_check_true
private theorem target68166 : target (flat 68166) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68167 : moveTest 68167 = true := by kernel_check_true
private theorem target68167 : target (flat 68167) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68168 : moveTest 68168 = true := by kernel_check_true
private theorem target68168 : target (flat 68168) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68169 : moveTest 68169 = true := by kernel_check_true
private theorem target68169 : target (flat 68169) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68170 : moveTest 68170 = true := by kernel_check_true
private theorem target68170 : target (flat 68170) = 24100 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 68163 ≤ a) (hi : a < 68171) :
    CheckedAddress a := by
  have choice : a = 68163 ∨ a = 68164 ∨ a = 68165 ∨ a = 68166 ∨ a = 68167 ∨ a = 68168 ∨ a = 68169 ∨ a = 68170 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68163]
    exact ⟨move68163, price24098⟩
  · unfold CheckedAddress
    rw [target68164]
    exact ⟨move68164, price24080⟩
  · unfold CheckedAddress
    rw [target68165]
    exact ⟨move68165, price24099⟩
  · unfold CheckedAddress
    rw [target68166]
    exact ⟨move68166, price24092⟩
  · unfold CheckedAddress
    rw [target68167]
    exact ⟨move68167, price24091⟩
  · unfold CheckedAddress
    rw [target68168]
    exact ⟨move68168, price24091⟩
  · unfold CheckedAddress
    rw [target68169]
    exact ⟨move68169, price24100⟩
  · unfold CheckedAddress
    rw [target68170]
    exact ⟨move68170, price24100⟩

end Levine.RankThreeLowCharts.Chart428
