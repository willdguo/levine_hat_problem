import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68227 : moveTest 68227 = true := by kernel_check_true
private theorem target68227 : target (flat 68227) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68228 : moveTest 68228 = true := by kernel_check_true
private theorem target68228 : target (flat 68228) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68229 : moveTest 68229 = true := by kernel_check_true
private theorem target68229 : target (flat 68229) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68230 : moveTest 68230 = true := by kernel_check_true
private theorem target68230 : target (flat 68230) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68231 : moveTest 68231 = true := by kernel_check_true
private theorem target68231 : target (flat 68231) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68232 : moveTest 68232 = true := by kernel_check_true
private theorem target68232 : target (flat 68232) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68233 : moveTest 68233 = true := by kernel_check_true
private theorem target68233 : target (flat 68233) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68234 : moveTest 68234 = true := by kernel_check_true
private theorem target68234 : target (flat 68234) = 24099 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 68227 ≤ a) (hi : a < 68235) :
    CheckedAddress a := by
  have choice : a = 68227 ∨ a = 68228 ∨ a = 68229 ∨ a = 68230 ∨ a = 68231 ∨ a = 68232 ∨ a = 68233 ∨ a = 68234 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68227]
    exact ⟨move68227, price24097⟩
  · unfold CheckedAddress
    rw [target68228]
    exact ⟨move68228, price24099⟩
  · unfold CheckedAddress
    rw [target68229]
    exact ⟨move68229, price24081⟩
  · unfold CheckedAddress
    rw [target68230]
    exact ⟨move68230, price24094⟩
  · unfold CheckedAddress
    rw [target68231]
    exact ⟨move68231, price24094⟩
  · unfold CheckedAddress
    rw [target68232]
    exact ⟨move68232, price24098⟩
  · unfold CheckedAddress
    rw [target68233]
    exact ⟨move68233, price24098⟩
  · unfold CheckedAddress
    rw [target68234]
    exact ⟨move68234, price24099⟩

end Levine.RankThreeLowCharts.Chart428
