import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68323 : moveTest 68323 = true := by kernel_check_true
private theorem target68323 : target (flat 68323) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68324 : moveTest 68324 = true := by kernel_check_true
private theorem target68324 : target (flat 68324) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68325 : moveTest 68325 = true := by kernel_check_true
private theorem target68325 : target (flat 68325) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68326 : moveTest 68326 = true := by kernel_check_true
private theorem target68326 : target (flat 68326) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68327 : moveTest 68327 = true := by kernel_check_true
private theorem target68327 : target (flat 68327) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68328 : moveTest 68328 = true := by kernel_check_true
private theorem target68328 : target (flat 68328) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68329 : moveTest 68329 = true := by kernel_check_true
private theorem target68329 : target (flat 68329) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68330 : moveTest 68330 = true := by kernel_check_true
private theorem target68330 : target (flat 68330) = 24105 := of_decide_eq_true (by kernel_check_true)

theorem moves41 (a : ℕ) (lo : 68323 ≤ a) (hi : a < 68331) :
    CheckedAddress a := by
  have choice : a = 68323 ∨ a = 68324 ∨ a = 68325 ∨ a = 68326 ∨ a = 68327 ∨ a = 68328 ∨ a = 68329 ∨ a = 68330 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68323]
    exact ⟨move68323, price24103⟩
  · unfold CheckedAddress
    rw [target68324]
    exact ⟨move68324, price24103⟩
  · unfold CheckedAddress
    rw [target68325]
    exact ⟨move68325, price24101⟩
  · unfold CheckedAddress
    rw [target68326]
    exact ⟨move68326, price24101⟩
  · unfold CheckedAddress
    rw [target68327]
    exact ⟨move68327, price24103⟩
  · unfold CheckedAddress
    rw [target68328]
    exact ⟨move68328, price24103⟩
  · unfold CheckedAddress
    rw [target68329]
    exact ⟨move68329, price24105⟩
  · unfold CheckedAddress
    rw [target68330]
    exact ⟨move68330, price24105⟩

end Levine.RankThreeLowCharts.Chart428
