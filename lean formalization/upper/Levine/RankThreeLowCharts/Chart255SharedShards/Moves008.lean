import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51204 : moveTest 51204 = true := by kernel_check_true
private theorem target51204 : target (flat 51204) = 17468 := of_decide_eq_true (by kernel_check_true)

private theorem move51205 : moveTest 51205 = true := by kernel_check_true
private theorem target51205 : target (flat 51205) = 17495 := of_decide_eq_true (by kernel_check_true)

private theorem move51206 : moveTest 51206 = true := by kernel_check_true
private theorem target51206 : target (flat 51206) = 17483 := of_decide_eq_true (by kernel_check_true)

private theorem move51207 : moveTest 51207 = true := by kernel_check_true
private theorem target51207 : target (flat 51207) = 17513 := of_decide_eq_true (by kernel_check_true)

private theorem move51208 : moveTest 51208 = true := by kernel_check_true
private theorem target51208 : target (flat 51208) = 17525 := of_decide_eq_true (by kernel_check_true)

private theorem move51209 : moveTest 51209 = true := by kernel_check_true
private theorem target51209 : target (flat 51209) = 17524 := of_decide_eq_true (by kernel_check_true)

private theorem move51210 : moveTest 51210 = true := by kernel_check_true
private theorem target51210 : target (flat 51210) = 17514 := of_decide_eq_true (by kernel_check_true)

private theorem move51211 : moveTest 51211 = true := by kernel_check_true
private theorem target51211 : target (flat 51211) = 17467 := of_decide_eq_true (by kernel_check_true)

private theorem move51212 : moveTest 51212 = true := by kernel_check_true
private theorem target51212 : target (flat 51212) = 17496 := of_decide_eq_true (by kernel_check_true)

private theorem move51213 : moveTest 51213 = true := by kernel_check_true
private theorem target51213 : target (flat 51213) = 17494 := of_decide_eq_true (by kernel_check_true)

private theorem move51214 : moveTest 51214 = true := by kernel_check_true
private theorem target51214 : target (flat 51214) = 17482 := of_decide_eq_true (by kernel_check_true)

private theorem move51215 : moveTest 51215 = true := by kernel_check_true
private theorem target51215 : target (flat 51215) = 17535 := of_decide_eq_true (by kernel_check_true)

private theorem move51216 : moveTest 51216 = true := by kernel_check_true
private theorem target51216 : target (flat 51216) = 17547 := of_decide_eq_true (by kernel_check_true)

private theorem move51217 : moveTest 51217 = true := by kernel_check_true
private theorem target51217 : target (flat 51217) = 17535 := of_decide_eq_true (by kernel_check_true)

private theorem move51218 : moveTest 51218 = true := by kernel_check_true
private theorem target51218 : target (flat 51218) = 17547 := of_decide_eq_true (by kernel_check_true)

private theorem move51219 : moveTest 51219 = true := by kernel_check_true
private theorem target51219 : target (flat 51219) = 17528 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 51204 ≤ a) (hi : a < 51220) :
    CheckedAddress a := by
  have choice : a = 51204 ∨ a = 51205 ∨ a = 51206 ∨ a = 51207 ∨ a = 51208 ∨ a = 51209 ∨ a = 51210 ∨ a = 51211 ∨ a = 51212 ∨ a = 51213 ∨ a = 51214 ∨ a = 51215 ∨ a = 51216 ∨ a = 51217 ∨ a = 51218 ∨ a = 51219 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51204]
    exact ⟨move51204, price17468⟩
  · unfold CheckedAddress
    rw [target51205]
    exact ⟨move51205, price17495⟩
  · unfold CheckedAddress
    rw [target51206]
    exact ⟨move51206, price17483⟩
  · unfold CheckedAddress
    rw [target51207]
    exact ⟨move51207, price17513⟩
  · unfold CheckedAddress
    rw [target51208]
    exact ⟨move51208, price17525⟩
  · unfold CheckedAddress
    rw [target51209]
    exact ⟨move51209, price17524⟩
  · unfold CheckedAddress
    rw [target51210]
    exact ⟨move51210, price17514⟩
  · unfold CheckedAddress
    rw [target51211]
    exact ⟨move51211, price17467⟩
  · unfold CheckedAddress
    rw [target51212]
    exact ⟨move51212, price17496⟩
  · unfold CheckedAddress
    rw [target51213]
    exact ⟨move51213, price17494⟩
  · unfold CheckedAddress
    rw [target51214]
    exact ⟨move51214, price17482⟩
  · unfold CheckedAddress
    rw [target51215]
    exact ⟨move51215, price17535⟩
  · unfold CheckedAddress
    rw [target51216]
    exact ⟨move51216, price17547⟩
  · unfold CheckedAddress
    rw [target51217]
    exact ⟨move51217, price17535⟩
  · unfold CheckedAddress
    rw [target51218]
    exact ⟨move51218, price17547⟩
  · unfold CheckedAddress
    rw [target51219]
    exact ⟨move51219, price17528⟩

end Levine.RankThreeLowCharts.Chart255
