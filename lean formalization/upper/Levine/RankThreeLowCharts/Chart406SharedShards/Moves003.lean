import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67342 : moveTest 67342 = true := by kernel_check_true
private theorem target67342 : target (flat 67342) = 23883 := of_decide_eq_true (by kernel_check_true)

private theorem move67343 : moveTest 67343 = true := by kernel_check_true
private theorem target67343 : target (flat 67343) = 23796 := of_decide_eq_true (by kernel_check_true)

private theorem move67344 : moveTest 67344 = true := by kernel_check_true
private theorem target67344 : target (flat 67344) = 23821 := of_decide_eq_true (by kernel_check_true)

private theorem move67345 : moveTest 67345 = true := by kernel_check_true
private theorem target67345 : target (flat 67345) = 23821 := of_decide_eq_true (by kernel_check_true)

private theorem move67346 : moveTest 67346 = true := by kernel_check_true
private theorem target67346 : target (flat 67346) = 23842 := of_decide_eq_true (by kernel_check_true)

private theorem move67347 : moveTest 67347 = true := by kernel_check_true
private theorem target67347 : target (flat 67347) = 23842 := of_decide_eq_true (by kernel_check_true)

private theorem move67348 : moveTest 67348 = true := by kernel_check_true
private theorem target67348 : target (flat 67348) = 23847 := of_decide_eq_true (by kernel_check_true)

private theorem move67349 : moveTest 67349 = true := by kernel_check_true
private theorem target67349 : target (flat 67349) = 23872 := of_decide_eq_true (by kernel_check_true)

private theorem move67350 : moveTest 67350 = true := by kernel_check_true
private theorem target67350 : target (flat 67350) = 23872 := of_decide_eq_true (by kernel_check_true)

private theorem move67351 : moveTest 67351 = true := by kernel_check_true
private theorem target67351 : target (flat 67351) = 23875 := of_decide_eq_true (by kernel_check_true)

private theorem move67352 : moveTest 67352 = true := by kernel_check_true
private theorem target67352 : target (flat 67352) = 23875 := of_decide_eq_true (by kernel_check_true)

private theorem move67353 : moveTest 67353 = true := by kernel_check_true
private theorem target67353 : target (flat 67353) = 23830 := of_decide_eq_true (by kernel_check_true)

private theorem move67354 : moveTest 67354 = true := by kernel_check_true
private theorem target67354 : target (flat 67354) = 23886 := of_decide_eq_true (by kernel_check_true)

private theorem move67355 : moveTest 67355 = true := by kernel_check_true
private theorem target67355 : target (flat 67355) = 23886 := of_decide_eq_true (by kernel_check_true)

private theorem move67356 : moveTest 67356 = true := by kernel_check_true
private theorem target67356 : target (flat 67356) = 23889 := of_decide_eq_true (by kernel_check_true)

private theorem move67357 : moveTest 67357 = true := by kernel_check_true
private theorem target67357 : target (flat 67357) = 23808 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 67342 ≤ a) (hi : a < 67358) :
    CheckedAddress a := by
  have choice : a = 67342 ∨ a = 67343 ∨ a = 67344 ∨ a = 67345 ∨ a = 67346 ∨ a = 67347 ∨ a = 67348 ∨ a = 67349 ∨ a = 67350 ∨ a = 67351 ∨ a = 67352 ∨ a = 67353 ∨ a = 67354 ∨ a = 67355 ∨ a = 67356 ∨ a = 67357 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67342]
    exact ⟨move67342, price23883⟩
  · unfold CheckedAddress
    rw [target67343]
    exact ⟨move67343, price23796⟩
  · unfold CheckedAddress
    rw [target67344]
    exact ⟨move67344, price23821⟩
  · unfold CheckedAddress
    rw [target67345]
    exact ⟨move67345, price23821⟩
  · unfold CheckedAddress
    rw [target67346]
    exact ⟨move67346, price23842⟩
  · unfold CheckedAddress
    rw [target67347]
    exact ⟨move67347, price23842⟩
  · unfold CheckedAddress
    rw [target67348]
    exact ⟨move67348, price23847⟩
  · unfold CheckedAddress
    rw [target67349]
    exact ⟨move67349, price23872⟩
  · unfold CheckedAddress
    rw [target67350]
    exact ⟨move67350, price23872⟩
  · unfold CheckedAddress
    rw [target67351]
    exact ⟨move67351, price23875⟩
  · unfold CheckedAddress
    rw [target67352]
    exact ⟨move67352, price23875⟩
  · unfold CheckedAddress
    rw [target67353]
    exact ⟨move67353, price23830⟩
  · unfold CheckedAddress
    rw [target67354]
    exact ⟨move67354, price23886⟩
  · unfold CheckedAddress
    rw [target67355]
    exact ⟨move67355, price23886⟩
  · unfold CheckedAddress
    rw [target67356]
    exact ⟨move67356, price23889⟩
  · unfold CheckedAddress
    rw [target67357]
    exact ⟨move67357, price23808⟩

end Levine.RankThreeLowCharts.Chart406
