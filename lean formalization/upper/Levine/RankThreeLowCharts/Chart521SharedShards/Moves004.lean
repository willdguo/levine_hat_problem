import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82392 : moveTest 82392 = true := by kernel_check_true
private theorem target82392 : target (flat 82392) = 31590 := of_decide_eq_true (by kernel_check_true)

private theorem move82393 : moveTest 82393 = true := by kernel_check_true
private theorem target82393 : target (flat 82393) = 31589 := of_decide_eq_true (by kernel_check_true)

private theorem move82394 : moveTest 82394 = true := by kernel_check_true
private theorem target82394 : target (flat 82394) = 31596 := of_decide_eq_true (by kernel_check_true)

private theorem move82395 : moveTest 82395 = true := by kernel_check_true
private theorem target82395 : target (flat 82395) = 31594 := of_decide_eq_true (by kernel_check_true)

private theorem move82396 : moveTest 82396 = true := by kernel_check_true
private theorem target82396 : target (flat 82396) = 31595 := of_decide_eq_true (by kernel_check_true)

private theorem move82397 : moveTest 82397 = true := by kernel_check_true
private theorem target82397 : target (flat 82397) = 31593 := of_decide_eq_true (by kernel_check_true)

private theorem move82398 : moveTest 82398 = true := by kernel_check_true
private theorem target82398 : target (flat 82398) = 31592 := of_decide_eq_true (by kernel_check_true)

private theorem move82399 : moveTest 82399 = true := by kernel_check_true
private theorem target82399 : target (flat 82399) = 31604 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 82392 ≤ a) (hi : a < 82400) :
    CheckedAddress a := by
  have choice : a = 82392 ∨ a = 82393 ∨ a = 82394 ∨ a = 82395 ∨ a = 82396 ∨ a = 82397 ∨ a = 82398 ∨ a = 82399 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82392]
    exact ⟨move82392, price31590⟩
  · unfold CheckedAddress
    rw [target82393]
    exact ⟨move82393, price31589⟩
  · unfold CheckedAddress
    rw [target82394]
    exact ⟨move82394, price31596⟩
  · unfold CheckedAddress
    rw [target82395]
    exact ⟨move82395, price31594⟩
  · unfold CheckedAddress
    rw [target82396]
    exact ⟨move82396, price31595⟩
  · unfold CheckedAddress
    rw [target82397]
    exact ⟨move82397, price31593⟩
  · unfold CheckedAddress
    rw [target82398]
    exact ⟨move82398, price31592⟩
  · unfold CheckedAddress
    rw [target82399]
    exact ⟨move82399, price31604⟩

end Levine.RankThreeLowCharts.Chart521
