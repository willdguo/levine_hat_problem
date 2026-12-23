import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80376 : moveTest 80376 = true := by kernel_check_true
private theorem target80376 : target (flat 80376) = 30745 := of_decide_eq_true (by kernel_check_true)

private theorem move80377 : moveTest 80377 = true := by kernel_check_true
private theorem target80377 : target (flat 80377) = 30759 := of_decide_eq_true (by kernel_check_true)

private theorem move80378 : moveTest 80378 = true := by kernel_check_true
private theorem target80378 : target (flat 80378) = 30787 := of_decide_eq_true (by kernel_check_true)

private theorem move80379 : moveTest 80379 = true := by kernel_check_true
private theorem target80379 : target (flat 80379) = 30738 := of_decide_eq_true (by kernel_check_true)

private theorem move80380 : moveTest 80380 = true := by kernel_check_true
private theorem target80380 : target (flat 80380) = 30785 := of_decide_eq_true (by kernel_check_true)

private theorem move80381 : moveTest 80381 = true := by kernel_check_true
private theorem target80381 : target (flat 80381) = 30786 := of_decide_eq_true (by kernel_check_true)

private theorem move80382 : moveTest 80382 = true := by kernel_check_true
private theorem target80382 : target (flat 80382) = 30781 := of_decide_eq_true (by kernel_check_true)

private theorem move80383 : moveTest 80383 = true := by kernel_check_true
private theorem target80383 : target (flat 80383) = 30754 := of_decide_eq_true (by kernel_check_true)

private theorem move80384 : moveTest 80384 = true := by kernel_check_true
private theorem target80384 : target (flat 80384) = 30778 := of_decide_eq_true (by kernel_check_true)

private theorem move80385 : moveTest 80385 = true := by kernel_check_true
private theorem target80385 : target (flat 80385) = 30744 := of_decide_eq_true (by kernel_check_true)

private theorem move80386 : moveTest 80386 = true := by kernel_check_true
private theorem target80386 : target (flat 80386) = 30730 := of_decide_eq_true (by kernel_check_true)

private theorem move80387 : moveTest 80387 = true := by kernel_check_true
private theorem target80387 : target (flat 80387) = 30735 := of_decide_eq_true (by kernel_check_true)

private theorem move80388 : moveTest 80388 = true := by kernel_check_true
private theorem target80388 : target (flat 80388) = 30768 := of_decide_eq_true (by kernel_check_true)

private theorem move80389 : moveTest 80389 = true := by kernel_check_true
private theorem target80389 : target (flat 80389) = 30746 := of_decide_eq_true (by kernel_check_true)

private theorem move80390 : moveTest 80390 = true := by kernel_check_true
private theorem target80390 : target (flat 80390) = 30773 := of_decide_eq_true (by kernel_check_true)

private theorem move80391 : moveTest 80391 = true := by kernel_check_true
private theorem target80391 : target (flat 80391) = 30740 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 80376 ≤ a) (hi : a < 80392) :
    CheckedAddress a := by
  have choice : a = 80376 ∨ a = 80377 ∨ a = 80378 ∨ a = 80379 ∨ a = 80380 ∨ a = 80381 ∨ a = 80382 ∨ a = 80383 ∨ a = 80384 ∨ a = 80385 ∨ a = 80386 ∨ a = 80387 ∨ a = 80388 ∨ a = 80389 ∨ a = 80390 ∨ a = 80391 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80376]
    exact ⟨move80376, price30745⟩
  · unfold CheckedAddress
    rw [target80377]
    exact ⟨move80377, price30759⟩
  · unfold CheckedAddress
    rw [target80378]
    exact ⟨move80378, price30787⟩
  · unfold CheckedAddress
    rw [target80379]
    exact ⟨move80379, price30738⟩
  · unfold CheckedAddress
    rw [target80380]
    exact ⟨move80380, price30785⟩
  · unfold CheckedAddress
    rw [target80381]
    exact ⟨move80381, price30786⟩
  · unfold CheckedAddress
    rw [target80382]
    exact ⟨move80382, price30781⟩
  · unfold CheckedAddress
    rw [target80383]
    exact ⟨move80383, price30754⟩
  · unfold CheckedAddress
    rw [target80384]
    exact ⟨move80384, price30778⟩
  · unfold CheckedAddress
    rw [target80385]
    exact ⟨move80385, price30744⟩
  · unfold CheckedAddress
    rw [target80386]
    exact ⟨move80386, price30730⟩
  · unfold CheckedAddress
    rw [target80387]
    exact ⟨move80387, price30735⟩
  · unfold CheckedAddress
    rw [target80388]
    exact ⟨move80388, price30768⟩
  · unfold CheckedAddress
    rw [target80389]
    exact ⟨move80389, price30746⟩
  · unfold CheckedAddress
    rw [target80390]
    exact ⟨move80390, price30773⟩
  · unfold CheckedAddress
    rw [target80391]
    exact ⟨move80391, price30740⟩

end Levine.RankThreeLowCharts.Chart509
