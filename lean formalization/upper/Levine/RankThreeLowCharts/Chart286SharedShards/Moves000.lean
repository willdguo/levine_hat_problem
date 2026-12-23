import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57473 : moveTest 57473 = true := by kernel_check_true
private theorem target57473 : target (flat 57473) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57474 : moveTest 57474 = true := by kernel_check_true
private theorem target57474 : target (flat 57474) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57475 : moveTest 57475 = true := by kernel_check_true
private theorem target57475 : target (flat 57475) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57476 : moveTest 57476 = true := by kernel_check_true
private theorem target57476 : target (flat 57476) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57477 : moveTest 57477 = true := by kernel_check_true
private theorem target57477 : target (flat 57477) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57478 : moveTest 57478 = true := by kernel_check_true
private theorem target57478 : target (flat 57478) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57479 : moveTest 57479 = true := by kernel_check_true
private theorem target57479 : target (flat 57479) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57480 : moveTest 57480 = true := by kernel_check_true
private theorem target57480 : target (flat 57480) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57481 : moveTest 57481 = true := by kernel_check_true
private theorem target57481 : target (flat 57481) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57482 : moveTest 57482 = true := by kernel_check_true
private theorem target57482 : target (flat 57482) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57483 : moveTest 57483 = true := by kernel_check_true
private theorem target57483 : target (flat 57483) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57484 : moveTest 57484 = true := by kernel_check_true
private theorem target57484 : target (flat 57484) = 19038 := of_decide_eq_true (by kernel_check_true)

private theorem move57485 : moveTest 57485 = true := by kernel_check_true
private theorem target57485 : target (flat 57485) = 19071 := of_decide_eq_true (by kernel_check_true)

private theorem move57486 : moveTest 57486 = true := by kernel_check_true
private theorem target57486 : target (flat 57486) = 19071 := of_decide_eq_true (by kernel_check_true)

private theorem move57487 : moveTest 57487 = true := by kernel_check_true
private theorem target57487 : target (flat 57487) = 19071 := of_decide_eq_true (by kernel_check_true)

private theorem move57488 : moveTest 57488 = true := by kernel_check_true
private theorem target57488 : target (flat 57488) = 19071 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 57473 ≤ a) (hi : a < 57489) :
    CheckedAddress a := by
  have choice : a = 57473 ∨ a = 57474 ∨ a = 57475 ∨ a = 57476 ∨ a = 57477 ∨ a = 57478 ∨ a = 57479 ∨ a = 57480 ∨ a = 57481 ∨ a = 57482 ∨ a = 57483 ∨ a = 57484 ∨ a = 57485 ∨ a = 57486 ∨ a = 57487 ∨ a = 57488 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57473]
    exact ⟨move57473, price19038⟩
  · unfold CheckedAddress
    rw [target57474]
    exact ⟨move57474, price19038⟩
  · unfold CheckedAddress
    rw [target57475]
    exact ⟨move57475, price19038⟩
  · unfold CheckedAddress
    rw [target57476]
    exact ⟨move57476, price19038⟩
  · unfold CheckedAddress
    rw [target57477]
    exact ⟨move57477, price19056⟩
  · unfold CheckedAddress
    rw [target57478]
    exact ⟨move57478, price19056⟩
  · unfold CheckedAddress
    rw [target57479]
    exact ⟨move57479, price19056⟩
  · unfold CheckedAddress
    rw [target57480]
    exact ⟨move57480, price19056⟩
  · unfold CheckedAddress
    rw [target57481]
    exact ⟨move57481, price19038⟩
  · unfold CheckedAddress
    rw [target57482]
    exact ⟨move57482, price19038⟩
  · unfold CheckedAddress
    rw [target57483]
    exact ⟨move57483, price19038⟩
  · unfold CheckedAddress
    rw [target57484]
    exact ⟨move57484, price19038⟩
  · unfold CheckedAddress
    rw [target57485]
    exact ⟨move57485, price19071⟩
  · unfold CheckedAddress
    rw [target57486]
    exact ⟨move57486, price19071⟩
  · unfold CheckedAddress
    rw [target57487]
    exact ⟨move57487, price19071⟩
  · unfold CheckedAddress
    rw [target57488]
    exact ⟨move57488, price19071⟩

end Levine.RankThreeLowCharts.Chart286
