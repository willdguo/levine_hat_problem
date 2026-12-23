import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34330 : moveTest 34330 = true := by kernel_check_true
private theorem target34330 : target (flat 34330) = 10851 := of_decide_eq_true (by kernel_check_true)

private theorem move34331 : moveTest 34331 = true := by kernel_check_true
private theorem target34331 : target (flat 34331) = 10885 := of_decide_eq_true (by kernel_check_true)

private theorem move34332 : moveTest 34332 = true := by kernel_check_true
private theorem target34332 : target (flat 34332) = 10885 := of_decide_eq_true (by kernel_check_true)

private theorem move34333 : moveTest 34333 = true := by kernel_check_true
private theorem target34333 : target (flat 34333) = 10884 := of_decide_eq_true (by kernel_check_true)

private theorem move34334 : moveTest 34334 = true := by kernel_check_true
private theorem target34334 : target (flat 34334) = 10851 := of_decide_eq_true (by kernel_check_true)

private theorem move34335 : moveTest 34335 = true := by kernel_check_true
private theorem target34335 : target (flat 34335) = 10885 := of_decide_eq_true (by kernel_check_true)

private theorem move34336 : moveTest 34336 = true := by kernel_check_true
private theorem target34336 : target (flat 34336) = 10885 := of_decide_eq_true (by kernel_check_true)

private theorem move34337 : moveTest 34337 = true := by kernel_check_true
private theorem target34337 : target (flat 34337) = 10886 := of_decide_eq_true (by kernel_check_true)

private theorem move34338 : moveTest 34338 = true := by kernel_check_true
private theorem target34338 : target (flat 34338) = 10886 := of_decide_eq_true (by kernel_check_true)

private theorem move34339 : moveTest 34339 = true := by kernel_check_true
private theorem target34339 : target (flat 34339) = 10887 := of_decide_eq_true (by kernel_check_true)

private theorem move34340 : moveTest 34340 = true := by kernel_check_true
private theorem target34340 : target (flat 34340) = 10852 := of_decide_eq_true (by kernel_check_true)

private theorem move34341 : moveTest 34341 = true := by kernel_check_true
private theorem target34341 : target (flat 34341) = 10888 := of_decide_eq_true (by kernel_check_true)

private theorem move34342 : moveTest 34342 = true := by kernel_check_true
private theorem target34342 : target (flat 34342) = 10888 := of_decide_eq_true (by kernel_check_true)

private theorem move34343 : moveTest 34343 = true := by kernel_check_true
private theorem target34343 : target (flat 34343) = 10887 := of_decide_eq_true (by kernel_check_true)

private theorem move34344 : moveTest 34344 = true := by kernel_check_true
private theorem target34344 : target (flat 34344) = 10852 := of_decide_eq_true (by kernel_check_true)

private theorem move34345 : moveTest 34345 = true := by kernel_check_true
private theorem target34345 : target (flat 34345) = 10888 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 34330 ≤ a) (hi : a < 34346) :
    CheckedAddress a := by
  have choice : a = 34330 ∨ a = 34331 ∨ a = 34332 ∨ a = 34333 ∨ a = 34334 ∨ a = 34335 ∨ a = 34336 ∨ a = 34337 ∨ a = 34338 ∨ a = 34339 ∨ a = 34340 ∨ a = 34341 ∨ a = 34342 ∨ a = 34343 ∨ a = 34344 ∨ a = 34345 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34330]
    exact ⟨move34330, price10851⟩
  · unfold CheckedAddress
    rw [target34331]
    exact ⟨move34331, price10885⟩
  · unfold CheckedAddress
    rw [target34332]
    exact ⟨move34332, price10885⟩
  · unfold CheckedAddress
    rw [target34333]
    exact ⟨move34333, price10884⟩
  · unfold CheckedAddress
    rw [target34334]
    exact ⟨move34334, price10851⟩
  · unfold CheckedAddress
    rw [target34335]
    exact ⟨move34335, price10885⟩
  · unfold CheckedAddress
    rw [target34336]
    exact ⟨move34336, price10885⟩
  · unfold CheckedAddress
    rw [target34337]
    exact ⟨move34337, price10886⟩
  · unfold CheckedAddress
    rw [target34338]
    exact ⟨move34338, price10886⟩
  · unfold CheckedAddress
    rw [target34339]
    exact ⟨move34339, price10887⟩
  · unfold CheckedAddress
    rw [target34340]
    exact ⟨move34340, price10852⟩
  · unfold CheckedAddress
    rw [target34341]
    exact ⟨move34341, price10888⟩
  · unfold CheckedAddress
    rw [target34342]
    exact ⟨move34342, price10888⟩
  · unfold CheckedAddress
    rw [target34343]
    exact ⟨move34343, price10887⟩
  · unfold CheckedAddress
    rw [target34344]
    exact ⟨move34344, price10852⟩
  · unfold CheckedAddress
    rw [target34345]
    exact ⟨move34345, price10888⟩

end Levine.RankThreeLowCharts.Chart103
