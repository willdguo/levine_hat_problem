import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68251 : moveTest 68251 = true := by kernel_check_true
private theorem target68251 : target (flat 68251) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68252 : moveTest 68252 = true := by kernel_check_true
private theorem target68252 : target (flat 68252) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68253 : moveTest 68253 = true := by kernel_check_true
private theorem target68253 : target (flat 68253) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68254 : moveTest 68254 = true := by kernel_check_true
private theorem target68254 : target (flat 68254) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68255 : moveTest 68255 = true := by kernel_check_true
private theorem target68255 : target (flat 68255) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68256 : moveTest 68256 = true := by kernel_check_true
private theorem target68256 : target (flat 68256) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68257 : moveTest 68257 = true := by kernel_check_true
private theorem target68257 : target (flat 68257) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68258 : moveTest 68258 = true := by kernel_check_true
private theorem target68258 : target (flat 68258) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 68251 ≤ a) (hi : a < 68259) :
    CheckedAddress a := by
  have choice : a = 68251 ∨ a = 68252 ∨ a = 68253 ∨ a = 68254 ∨ a = 68255 ∨ a = 68256 ∨ a = 68257 ∨ a = 68258 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68251]
    exact ⟨move68251, price24089⟩
  · unfold CheckedAddress
    rw [target68252]
    exact ⟨move68252, price24097⟩
  · unfold CheckedAddress
    rw [target68253]
    exact ⟨move68253, price24097⟩
  · unfold CheckedAddress
    rw [target68254]
    exact ⟨move68254, price24099⟩
  · unfold CheckedAddress
    rw [target68255]
    exact ⟨move68255, price24081⟩
  · unfold CheckedAddress
    rw [target68256]
    exact ⟨move68256, price24094⟩
  · unfold CheckedAddress
    rw [target68257]
    exact ⟨move68257, price24094⟩
  · unfold CheckedAddress
    rw [target68258]
    exact ⟨move68258, price24098⟩

end Levine.RankThreeLowCharts.Chart428
