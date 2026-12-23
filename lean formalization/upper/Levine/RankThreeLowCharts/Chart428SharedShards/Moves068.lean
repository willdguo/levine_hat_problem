import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68539 : moveTest 68539 = true := by kernel_check_true
private theorem target68539 : target (flat 68539) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68540 : moveTest 68540 = true := by kernel_check_true
private theorem target68540 : target (flat 68540) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68541 : moveTest 68541 = true := by kernel_check_true
private theorem target68541 : target (flat 68541) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68542 : moveTest 68542 = true := by kernel_check_true
private theorem target68542 : target (flat 68542) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68543 : moveTest 68543 = true := by kernel_check_true
private theorem target68543 : target (flat 68543) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68544 : moveTest 68544 = true := by kernel_check_true
private theorem target68544 : target (flat 68544) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68545 : moveTest 68545 = true := by kernel_check_true
private theorem target68545 : target (flat 68545) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68546 : moveTest 68546 = true := by kernel_check_true
private theorem target68546 : target (flat 68546) = 24079 := of_decide_eq_true (by kernel_check_true)

theorem moves68 (a : ℕ) (lo : 68539 ≤ a) (hi : a < 68547) :
    CheckedAddress a := by
  have choice : a = 68539 ∨ a = 68540 ∨ a = 68541 ∨ a = 68542 ∨ a = 68543 ∨ a = 68544 ∨ a = 68545 ∨ a = 68546 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68539]
    exact ⟨move68539, price24091⟩
  · unfold CheckedAddress
    rw [target68540]
    exact ⟨move68540, price24091⟩
  · unfold CheckedAddress
    rw [target68541]
    exact ⟨move68541, price24092⟩
  · unfold CheckedAddress
    rw [target68542]
    exact ⟨move68542, price24080⟩
  · unfold CheckedAddress
    rw [target68543]
    exact ⟨move68543, price24081⟩
  · unfold CheckedAddress
    rw [target68544]
    exact ⟨move68544, price24091⟩
  · unfold CheckedAddress
    rw [target68545]
    exact ⟨move68545, price24091⟩
  · unfold CheckedAddress
    rw [target68546]
    exact ⟨move68546, price24079⟩

end Levine.RankThreeLowCharts.Chart428
