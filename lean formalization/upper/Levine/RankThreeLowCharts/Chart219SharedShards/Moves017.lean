import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45529 : moveTest 45529 = true := by kernel_check_true
private theorem target45529 : target (flat 45529) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45530 : moveTest 45530 = true := by kernel_check_true
private theorem target45530 : target (flat 45530) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45531 : moveTest 45531 = true := by kernel_check_true
private theorem target45531 : target (flat 45531) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45532 : moveTest 45532 = true := by kernel_check_true
private theorem target45532 : target (flat 45532) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45533 : moveTest 45533 = true := by kernel_check_true
private theorem target45533 : target (flat 45533) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45534 : moveTest 45534 = true := by kernel_check_true
private theorem target45534 : target (flat 45534) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45535 : moveTest 45535 = true := by kernel_check_true
private theorem target45535 : target (flat 45535) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45536 : moveTest 45536 = true := by kernel_check_true
private theorem target45536 : target (flat 45536) = 16644 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 45529 ≤ a) (hi : a < 45537) :
    CheckedAddress a := by
  have choice : a = 45529 ∨ a = 45530 ∨ a = 45531 ∨ a = 45532 ∨ a = 45533 ∨ a = 45534 ∨ a = 45535 ∨ a = 45536 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45529]
    exact ⟨move45529, price16641⟩
  · unfold CheckedAddress
    rw [target45530]
    exact ⟨move45530, price16642⟩
  · unfold CheckedAddress
    rw [target45531]
    exact ⟨move45531, price16642⟩
  · unfold CheckedAddress
    rw [target45532]
    exact ⟨move45532, price16636⟩
  · unfold CheckedAddress
    rw [target45533]
    exact ⟨move45533, price16626⟩
  · unfold CheckedAddress
    rw [target45534]
    exact ⟨move45534, price16626⟩
  · unfold CheckedAddress
    rw [target45535]
    exact ⟨move45535, price16644⟩
  · unfold CheckedAddress
    rw [target45536]
    exact ⟨move45536, price16644⟩

end Levine.RankThreeLowCharts.Chart219
