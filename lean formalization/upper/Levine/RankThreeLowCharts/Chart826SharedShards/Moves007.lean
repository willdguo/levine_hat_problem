import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98522 : moveTest 98522 = true := by kernel_check_true
private theorem target98522 : target (flat 98522) = 41947 := of_decide_eq_true (by kernel_check_true)

private theorem move98523 : moveTest 98523 = true := by kernel_check_true
private theorem target98523 : target (flat 98523) = 41938 := of_decide_eq_true (by kernel_check_true)

private theorem move98524 : moveTest 98524 = true := by kernel_check_true
private theorem target98524 : target (flat 98524) = 41953 := of_decide_eq_true (by kernel_check_true)

private theorem move98525 : moveTest 98525 = true := by kernel_check_true
private theorem target98525 : target (flat 98525) = 41951 := of_decide_eq_true (by kernel_check_true)

private theorem move98526 : moveTest 98526 = true := by kernel_check_true
private theorem target98526 : target (flat 98526) = 41952 := of_decide_eq_true (by kernel_check_true)

private theorem move98527 : moveTest 98527 = true := by kernel_check_true
private theorem target98527 : target (flat 98527) = 41948 := of_decide_eq_true (by kernel_check_true)

private theorem move98528 : moveTest 98528 = true := by kernel_check_true
private theorem target98528 : target (flat 98528) = 41920 := of_decide_eq_true (by kernel_check_true)

private theorem move98529 : moveTest 98529 = true := by kernel_check_true
private theorem target98529 : target (flat 98529) = 41921 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 98522 ≤ a) (hi : a < 98530) :
    CheckedAddress a := by
  have choice : a = 98522 ∨ a = 98523 ∨ a = 98524 ∨ a = 98525 ∨ a = 98526 ∨ a = 98527 ∨ a = 98528 ∨ a = 98529 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98522]
    exact ⟨move98522, price41947⟩
  · unfold CheckedAddress
    rw [target98523]
    exact ⟨move98523, price41938⟩
  · unfold CheckedAddress
    rw [target98524]
    exact ⟨move98524, price41953⟩
  · unfold CheckedAddress
    rw [target98525]
    exact ⟨move98525, price41951⟩
  · unfold CheckedAddress
    rw [target98526]
    exact ⟨move98526, price41952⟩
  · unfold CheckedAddress
    rw [target98527]
    exact ⟨move98527, price41948⟩
  · unfold CheckedAddress
    rw [target98528]
    exact ⟨move98528, price41920⟩
  · unfold CheckedAddress
    rw [target98529]
    exact ⟨move98529, price41921⟩

end Levine.RankThreeLowCharts.Chart826
