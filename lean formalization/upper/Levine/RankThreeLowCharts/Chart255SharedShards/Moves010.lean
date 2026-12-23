import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51236 : moveTest 51236 = true := by kernel_check_true
private theorem target51236 : target (flat 51236) = 17529 := of_decide_eq_true (by kernel_check_true)

private theorem move51237 : moveTest 51237 = true := by kernel_check_true
private theorem target51237 : target (flat 51237) = 17550 := of_decide_eq_true (by kernel_check_true)

private theorem move51238 : moveTest 51238 = true := by kernel_check_true
private theorem target51238 : target (flat 51238) = 17563 := of_decide_eq_true (by kernel_check_true)

private theorem move51239 : moveTest 51239 = true := by kernel_check_true
private theorem target51239 : target (flat 51239) = 17563 := of_decide_eq_true (by kernel_check_true)

private theorem move51240 : moveTest 51240 = true := by kernel_check_true
private theorem target51240 : target (flat 51240) = 17549 := of_decide_eq_true (by kernel_check_true)

private theorem move51241 : moveTest 51241 = true := by kernel_check_true
private theorem target51241 : target (flat 51241) = 17562 := of_decide_eq_true (by kernel_check_true)

private theorem move51242 : moveTest 51242 = true := by kernel_check_true
private theorem target51242 : target (flat 51242) = 17562 := of_decide_eq_true (by kernel_check_true)

private theorem move51243 : moveTest 51243 = true := by kernel_check_true
private theorem target51243 : target (flat 51243) = 17515 := of_decide_eq_true (by kernel_check_true)

private theorem move51244 : moveTest 51244 = true := by kernel_check_true
private theorem target51244 : target (flat 51244) = 17507 := of_decide_eq_true (by kernel_check_true)

private theorem move51245 : moveTest 51245 = true := by kernel_check_true
private theorem target51245 : target (flat 51245) = 17519 := of_decide_eq_true (by kernel_check_true)

private theorem move51246 : moveTest 51246 = true := by kernel_check_true
private theorem target51246 : target (flat 51246) = 17492 := of_decide_eq_true (by kernel_check_true)

private theorem move51247 : moveTest 51247 = true := by kernel_check_true
private theorem target51247 : target (flat 51247) = 17488 := of_decide_eq_true (by kernel_check_true)

private theorem move51248 : moveTest 51248 = true := by kernel_check_true
private theorem target51248 : target (flat 51248) = 17544 := of_decide_eq_true (by kernel_check_true)

private theorem move51249 : moveTest 51249 = true := by kernel_check_true
private theorem target51249 : target (flat 51249) = 17539 := of_decide_eq_true (by kernel_check_true)

private theorem move51250 : moveTest 51250 = true := by kernel_check_true
private theorem target51250 : target (flat 51250) = 17556 := of_decide_eq_true (by kernel_check_true)

private theorem move51251 : moveTest 51251 = true := by kernel_check_true
private theorem target51251 : target (flat 51251) = 17554 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 51236 ≤ a) (hi : a < 51252) :
    CheckedAddress a := by
  have choice : a = 51236 ∨ a = 51237 ∨ a = 51238 ∨ a = 51239 ∨ a = 51240 ∨ a = 51241 ∨ a = 51242 ∨ a = 51243 ∨ a = 51244 ∨ a = 51245 ∨ a = 51246 ∨ a = 51247 ∨ a = 51248 ∨ a = 51249 ∨ a = 51250 ∨ a = 51251 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51236]
    exact ⟨move51236, price17529⟩
  · unfold CheckedAddress
    rw [target51237]
    exact ⟨move51237, price17550⟩
  · unfold CheckedAddress
    rw [target51238]
    exact ⟨move51238, price17563⟩
  · unfold CheckedAddress
    rw [target51239]
    exact ⟨move51239, price17563⟩
  · unfold CheckedAddress
    rw [target51240]
    exact ⟨move51240, price17549⟩
  · unfold CheckedAddress
    rw [target51241]
    exact ⟨move51241, price17562⟩
  · unfold CheckedAddress
    rw [target51242]
    exact ⟨move51242, price17562⟩
  · unfold CheckedAddress
    rw [target51243]
    exact ⟨move51243, price17515⟩
  · unfold CheckedAddress
    rw [target51244]
    exact ⟨move51244, price17507⟩
  · unfold CheckedAddress
    rw [target51245]
    exact ⟨move51245, price17519⟩
  · unfold CheckedAddress
    rw [target51246]
    exact ⟨move51246, price17492⟩
  · unfold CheckedAddress
    rw [target51247]
    exact ⟨move51247, price17488⟩
  · unfold CheckedAddress
    rw [target51248]
    exact ⟨move51248, price17544⟩
  · unfold CheckedAddress
    rw [target51249]
    exact ⟨move51249, price17539⟩
  · unfold CheckedAddress
    rw [target51250]
    exact ⟨move51250, price17556⟩
  · unfold CheckedAddress
    rw [target51251]
    exact ⟨move51251, price17554⟩

end Levine.RankThreeLowCharts.Chart255
