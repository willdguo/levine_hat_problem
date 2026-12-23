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

private theorem move80344 : moveTest 80344 = true := by kernel_check_true
private theorem target80344 : target (flat 80344) = 30772 := of_decide_eq_true (by kernel_check_true)

private theorem move80345 : moveTest 80345 = true := by kernel_check_true
private theorem target80345 : target (flat 80345) = 30744 := of_decide_eq_true (by kernel_check_true)

private theorem move80346 : moveTest 80346 = true := by kernel_check_true
private theorem target80346 : target (flat 80346) = 30738 := of_decide_eq_true (by kernel_check_true)

private theorem move80347 : moveTest 80347 = true := by kernel_check_true
private theorem target80347 : target (flat 80347) = 30730 := of_decide_eq_true (by kernel_check_true)

private theorem move80348 : moveTest 80348 = true := by kernel_check_true
private theorem target80348 : target (flat 80348) = 30768 := of_decide_eq_true (by kernel_check_true)

private theorem move80349 : moveTest 80349 = true := by kernel_check_true
private theorem target80349 : target (flat 80349) = 30786 := of_decide_eq_true (by kernel_check_true)

private theorem move80350 : moveTest 80350 = true := by kernel_check_true
private theorem target80350 : target (flat 80350) = 30775 := of_decide_eq_true (by kernel_check_true)

private theorem move80351 : moveTest 80351 = true := by kernel_check_true
private theorem target80351 : target (flat 80351) = 30742 := of_decide_eq_true (by kernel_check_true)

private theorem move80352 : moveTest 80352 = true := by kernel_check_true
private theorem target80352 : target (flat 80352) = 30785 := of_decide_eq_true (by kernel_check_true)

private theorem move80353 : moveTest 80353 = true := by kernel_check_true
private theorem target80353 : target (flat 80353) = 30773 := of_decide_eq_true (by kernel_check_true)

private theorem move80354 : moveTest 80354 = true := by kernel_check_true
private theorem target80354 : target (flat 80354) = 30740 := of_decide_eq_true (by kernel_check_true)

private theorem move80355 : moveTest 80355 = true := by kernel_check_true
private theorem target80355 : target (flat 80355) = 30781 := of_decide_eq_true (by kernel_check_true)

private theorem move80356 : moveTest 80356 = true := by kernel_check_true
private theorem target80356 : target (flat 80356) = 30787 := of_decide_eq_true (by kernel_check_true)

private theorem move80357 : moveTest 80357 = true := by kernel_check_true
private theorem target80357 : target (flat 80357) = 30754 := of_decide_eq_true (by kernel_check_true)

private theorem move80358 : moveTest 80358 = true := by kernel_check_true
private theorem target80358 : target (flat 80358) = 30746 := of_decide_eq_true (by kernel_check_true)

private theorem move80359 : moveTest 80359 = true := by kernel_check_true
private theorem target80359 : target (flat 80359) = 30735 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 80344 ≤ a) (hi : a < 80360) :
    CheckedAddress a := by
  have choice : a = 80344 ∨ a = 80345 ∨ a = 80346 ∨ a = 80347 ∨ a = 80348 ∨ a = 80349 ∨ a = 80350 ∨ a = 80351 ∨ a = 80352 ∨ a = 80353 ∨ a = 80354 ∨ a = 80355 ∨ a = 80356 ∨ a = 80357 ∨ a = 80358 ∨ a = 80359 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80344]
    exact ⟨move80344, price30772⟩
  · unfold CheckedAddress
    rw [target80345]
    exact ⟨move80345, price30744⟩
  · unfold CheckedAddress
    rw [target80346]
    exact ⟨move80346, price30738⟩
  · unfold CheckedAddress
    rw [target80347]
    exact ⟨move80347, price30730⟩
  · unfold CheckedAddress
    rw [target80348]
    exact ⟨move80348, price30768⟩
  · unfold CheckedAddress
    rw [target80349]
    exact ⟨move80349, price30786⟩
  · unfold CheckedAddress
    rw [target80350]
    exact ⟨move80350, price30775⟩
  · unfold CheckedAddress
    rw [target80351]
    exact ⟨move80351, price30742⟩
  · unfold CheckedAddress
    rw [target80352]
    exact ⟨move80352, price30785⟩
  · unfold CheckedAddress
    rw [target80353]
    exact ⟨move80353, price30773⟩
  · unfold CheckedAddress
    rw [target80354]
    exact ⟨move80354, price30740⟩
  · unfold CheckedAddress
    rw [target80355]
    exact ⟨move80355, price30781⟩
  · unfold CheckedAddress
    rw [target80356]
    exact ⟨move80356, price30787⟩
  · unfold CheckedAddress
    rw [target80357]
    exact ⟨move80357, price30754⟩
  · unfold CheckedAddress
    rw [target80358]
    exact ⟨move80358, price30746⟩
  · unfold CheckedAddress
    rw [target80359]
    exact ⟨move80359, price30735⟩

end Levine.RankThreeLowCharts.Chart509
