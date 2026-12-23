import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67326 : moveTest 67326 = true := by kernel_check_true
private theorem target67326 : target (flat 67326) = 23835 := of_decide_eq_true (by kernel_check_true)

private theorem move67327 : moveTest 67327 = true := by kernel_check_true
private theorem target67327 : target (flat 67327) = 23801 := of_decide_eq_true (by kernel_check_true)

private theorem move67328 : moveTest 67328 = true := by kernel_check_true
private theorem target67328 : target (flat 67328) = 23799 := of_decide_eq_true (by kernel_check_true)

private theorem move67329 : moveTest 67329 = true := by kernel_check_true
private theorem target67329 : target (flat 67329) = 23837 := of_decide_eq_true (by kernel_check_true)

private theorem move67330 : moveTest 67330 = true := by kernel_check_true
private theorem target67330 : target (flat 67330) = 23843 := of_decide_eq_true (by kernel_check_true)

private theorem move67331 : moveTest 67331 = true := by kernel_check_true
private theorem target67331 : target (flat 67331) = 23869 := of_decide_eq_true (by kernel_check_true)

private theorem move67332 : moveTest 67332 = true := by kernel_check_true
private theorem target67332 : target (flat 67332) = 23869 := of_decide_eq_true (by kernel_check_true)

private theorem move67333 : moveTest 67333 = true := by kernel_check_true
private theorem target67333 : target (flat 67333) = 23816 := of_decide_eq_true (by kernel_check_true)

private theorem move67334 : moveTest 67334 = true := by kernel_check_true
private theorem target67334 : target (flat 67334) = 23813 := of_decide_eq_true (by kernel_check_true)

private theorem move67335 : moveTest 67335 = true := by kernel_check_true
private theorem target67335 : target (flat 67335) = 23813 := of_decide_eq_true (by kernel_check_true)

private theorem move67336 : moveTest 67336 = true := by kernel_check_true
private theorem target67336 : target (flat 67336) = 23794 := of_decide_eq_true (by kernel_check_true)

private theorem move67337 : moveTest 67337 = true := by kernel_check_true
private theorem target67337 : target (flat 67337) = 23836 := of_decide_eq_true (by kernel_check_true)

private theorem move67338 : moveTest 67338 = true := by kernel_check_true
private theorem target67338 : target (flat 67338) = 23836 := of_decide_eq_true (by kernel_check_true)

private theorem move67339 : moveTest 67339 = true := by kernel_check_true
private theorem target67339 : target (flat 67339) = 23840 := of_decide_eq_true (by kernel_check_true)

private theorem move67340 : moveTest 67340 = true := by kernel_check_true
private theorem target67340 : target (flat 67340) = 23850 := of_decide_eq_true (by kernel_check_true)

private theorem move67341 : moveTest 67341 = true := by kernel_check_true
private theorem target67341 : target (flat 67341) = 23883 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 67326 ≤ a) (hi : a < 67342) :
    CheckedAddress a := by
  have choice : a = 67326 ∨ a = 67327 ∨ a = 67328 ∨ a = 67329 ∨ a = 67330 ∨ a = 67331 ∨ a = 67332 ∨ a = 67333 ∨ a = 67334 ∨ a = 67335 ∨ a = 67336 ∨ a = 67337 ∨ a = 67338 ∨ a = 67339 ∨ a = 67340 ∨ a = 67341 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67326]
    exact ⟨move67326, price23835⟩
  · unfold CheckedAddress
    rw [target67327]
    exact ⟨move67327, price23801⟩
  · unfold CheckedAddress
    rw [target67328]
    exact ⟨move67328, price23799⟩
  · unfold CheckedAddress
    rw [target67329]
    exact ⟨move67329, price23837⟩
  · unfold CheckedAddress
    rw [target67330]
    exact ⟨move67330, price23843⟩
  · unfold CheckedAddress
    rw [target67331]
    exact ⟨move67331, price23869⟩
  · unfold CheckedAddress
    rw [target67332]
    exact ⟨move67332, price23869⟩
  · unfold CheckedAddress
    rw [target67333]
    exact ⟨move67333, price23816⟩
  · unfold CheckedAddress
    rw [target67334]
    exact ⟨move67334, price23813⟩
  · unfold CheckedAddress
    rw [target67335]
    exact ⟨move67335, price23813⟩
  · unfold CheckedAddress
    rw [target67336]
    exact ⟨move67336, price23794⟩
  · unfold CheckedAddress
    rw [target67337]
    exact ⟨move67337, price23836⟩
  · unfold CheckedAddress
    rw [target67338]
    exact ⟨move67338, price23836⟩
  · unfold CheckedAddress
    rw [target67339]
    exact ⟨move67339, price23840⟩
  · unfold CheckedAddress
    rw [target67340]
    exact ⟨move67340, price23850⟩
  · unfold CheckedAddress
    rw [target67341]
    exact ⟨move67341, price23883⟩

end Levine.RankThreeLowCharts.Chart406
