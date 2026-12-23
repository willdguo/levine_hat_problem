import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51252 : moveTest 51252 = true := by kernel_check_true
private theorem target51252 : target (flat 51252) = 17558 := of_decide_eq_true (by kernel_check_true)

private theorem move51253 : moveTest 51253 = true := by kernel_check_true
private theorem target51253 : target (flat 51253) = 17480 := of_decide_eq_true (by kernel_check_true)

private theorem move51254 : moveTest 51254 = true := by kernel_check_true
private theorem target51254 : target (flat 51254) = 17476 := of_decide_eq_true (by kernel_check_true)

private theorem move51255 : moveTest 51255 = true := by kernel_check_true
private theorem target51255 : target (flat 51255) = 17520 := of_decide_eq_true (by kernel_check_true)

private theorem move51256 : moveTest 51256 = true := by kernel_check_true
private theorem target51256 : target (flat 51256) = 17479 := of_decide_eq_true (by kernel_check_true)

private theorem move51257 : moveTest 51257 = true := by kernel_check_true
private theorem target51257 : target (flat 51257) = 17517 := of_decide_eq_true (by kernel_check_true)

private theorem move51258 : moveTest 51258 = true := by kernel_check_true
private theorem target51258 : target (flat 51258) = 17497 := of_decide_eq_true (by kernel_check_true)

private theorem move51259 : moveTest 51259 = true := by kernel_check_true
private theorem target51259 : target (flat 51259) = 17546 := of_decide_eq_true (by kernel_check_true)

private theorem move51260 : moveTest 51260 = true := by kernel_check_true
private theorem target51260 : target (flat 51260) = 17559 := of_decide_eq_true (by kernel_check_true)

private theorem move51261 : moveTest 51261 = true := by kernel_check_true
private theorem target51261 : target (flat 51261) = 17532 := of_decide_eq_true (by kernel_check_true)

private theorem move51262 : moveTest 51262 = true := by kernel_check_true
private theorem target51262 : target (flat 51262) = 17552 := of_decide_eq_true (by kernel_check_true)

private theorem move51263 : moveTest 51263 = true := by kernel_check_true
private theorem target51263 : target (flat 51263) = 17551 := of_decide_eq_true (by kernel_check_true)

private theorem move51264 : moveTest 51264 = true := by kernel_check_true
private theorem target51264 : target (flat 51264) = 17492 := of_decide_eq_true (by kernel_check_true)

private theorem move51265 : moveTest 51265 = true := by kernel_check_true
private theorem target51265 : target (flat 51265) = 17519 := of_decide_eq_true (by kernel_check_true)

private theorem move51266 : moveTest 51266 = true := by kernel_check_true
private theorem target51266 : target (flat 51266) = 17488 := of_decide_eq_true (by kernel_check_true)

private theorem move51267 : moveTest 51267 = true := by kernel_check_true
private theorem target51267 : target (flat 51267) = 17515 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 51252 ≤ a) (hi : a < 51268) :
    CheckedAddress a := by
  have choice : a = 51252 ∨ a = 51253 ∨ a = 51254 ∨ a = 51255 ∨ a = 51256 ∨ a = 51257 ∨ a = 51258 ∨ a = 51259 ∨ a = 51260 ∨ a = 51261 ∨ a = 51262 ∨ a = 51263 ∨ a = 51264 ∨ a = 51265 ∨ a = 51266 ∨ a = 51267 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51252]
    exact ⟨move51252, price17558⟩
  · unfold CheckedAddress
    rw [target51253]
    exact ⟨move51253, price17480⟩
  · unfold CheckedAddress
    rw [target51254]
    exact ⟨move51254, price17476⟩
  · unfold CheckedAddress
    rw [target51255]
    exact ⟨move51255, price17520⟩
  · unfold CheckedAddress
    rw [target51256]
    exact ⟨move51256, price17479⟩
  · unfold CheckedAddress
    rw [target51257]
    exact ⟨move51257, price17517⟩
  · unfold CheckedAddress
    rw [target51258]
    exact ⟨move51258, price17497⟩
  · unfold CheckedAddress
    rw [target51259]
    exact ⟨move51259, price17546⟩
  · unfold CheckedAddress
    rw [target51260]
    exact ⟨move51260, price17559⟩
  · unfold CheckedAddress
    rw [target51261]
    exact ⟨move51261, price17532⟩
  · unfold CheckedAddress
    rw [target51262]
    exact ⟨move51262, price17552⟩
  · unfold CheckedAddress
    rw [target51263]
    exact ⟨move51263, price17551⟩
  · unfold CheckedAddress
    rw [target51264]
    exact ⟨move51264, price17492⟩
  · unfold CheckedAddress
    rw [target51265]
    exact ⟨move51265, price17519⟩
  · unfold CheckedAddress
    rw [target51266]
    exact ⟨move51266, price17488⟩
  · unfold CheckedAddress
    rw [target51267]
    exact ⟨move51267, price17515⟩

end Levine.RankThreeLowCharts.Chart255
