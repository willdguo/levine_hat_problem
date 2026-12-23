import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51172 : moveTest 51172 = true := by kernel_check_true
private theorem target51172 : target (flat 51172) = 17474 := of_decide_eq_true (by kernel_check_true)

private theorem move51173 : moveTest 51173 = true := by kernel_check_true
private theorem target51173 : target (flat 51173) = 17469 := of_decide_eq_true (by kernel_check_true)

private theorem move51174 : moveTest 51174 = true := by kernel_check_true
private theorem target51174 : target (flat 51174) = 17471 := of_decide_eq_true (by kernel_check_true)

private theorem move51175 : moveTest 51175 = true := by kernel_check_true
private theorem target51175 : target (flat 51175) = 17470 := of_decide_eq_true (by kernel_check_true)

private theorem move51176 : moveTest 51176 = true := by kernel_check_true
private theorem target51176 : target (flat 51176) = 17523 := of_decide_eq_true (by kernel_check_true)

private theorem move51177 : moveTest 51177 = true := by kernel_check_true
private theorem target51177 : target (flat 51177) = 17468 := of_decide_eq_true (by kernel_check_true)

private theorem move51178 : moveTest 51178 = true := by kernel_check_true
private theorem target51178 : target (flat 51178) = 17483 := of_decide_eq_true (by kernel_check_true)

private theorem move51179 : moveTest 51179 = true := by kernel_check_true
private theorem target51179 : target (flat 51179) = 17495 := of_decide_eq_true (by kernel_check_true)

private theorem move51180 : moveTest 51180 = true := by kernel_check_true
private theorem target51180 : target (flat 51180) = 17513 := of_decide_eq_true (by kernel_check_true)

private theorem move51181 : moveTest 51181 = true := by kernel_check_true
private theorem target51181 : target (flat 51181) = 17525 := of_decide_eq_true (by kernel_check_true)

private theorem move51182 : moveTest 51182 = true := by kernel_check_true
private theorem target51182 : target (flat 51182) = 17524 := of_decide_eq_true (by kernel_check_true)

private theorem move51183 : moveTest 51183 = true := by kernel_check_true
private theorem target51183 : target (flat 51183) = 17514 := of_decide_eq_true (by kernel_check_true)

private theorem move51184 : moveTest 51184 = true := by kernel_check_true
private theorem target51184 : target (flat 51184) = 17467 := of_decide_eq_true (by kernel_check_true)

private theorem move51185 : moveTest 51185 = true := by kernel_check_true
private theorem target51185 : target (flat 51185) = 17496 := of_decide_eq_true (by kernel_check_true)

private theorem move51186 : moveTest 51186 = true := by kernel_check_true
private theorem target51186 : target (flat 51186) = 17482 := of_decide_eq_true (by kernel_check_true)

private theorem move51187 : moveTest 51187 = true := by kernel_check_true
private theorem target51187 : target (flat 51187) = 17494 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 51172 ≤ a) (hi : a < 51188) :
    CheckedAddress a := by
  have choice : a = 51172 ∨ a = 51173 ∨ a = 51174 ∨ a = 51175 ∨ a = 51176 ∨ a = 51177 ∨ a = 51178 ∨ a = 51179 ∨ a = 51180 ∨ a = 51181 ∨ a = 51182 ∨ a = 51183 ∨ a = 51184 ∨ a = 51185 ∨ a = 51186 ∨ a = 51187 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51172]
    exact ⟨move51172, price17474⟩
  · unfold CheckedAddress
    rw [target51173]
    exact ⟨move51173, price17469⟩
  · unfold CheckedAddress
    rw [target51174]
    exact ⟨move51174, price17471⟩
  · unfold CheckedAddress
    rw [target51175]
    exact ⟨move51175, price17470⟩
  · unfold CheckedAddress
    rw [target51176]
    exact ⟨move51176, price17523⟩
  · unfold CheckedAddress
    rw [target51177]
    exact ⟨move51177, price17468⟩
  · unfold CheckedAddress
    rw [target51178]
    exact ⟨move51178, price17483⟩
  · unfold CheckedAddress
    rw [target51179]
    exact ⟨move51179, price17495⟩
  · unfold CheckedAddress
    rw [target51180]
    exact ⟨move51180, price17513⟩
  · unfold CheckedAddress
    rw [target51181]
    exact ⟨move51181, price17525⟩
  · unfold CheckedAddress
    rw [target51182]
    exact ⟨move51182, price17524⟩
  · unfold CheckedAddress
    rw [target51183]
    exact ⟨move51183, price17514⟩
  · unfold CheckedAddress
    rw [target51184]
    exact ⟨move51184, price17467⟩
  · unfold CheckedAddress
    rw [target51185]
    exact ⟨move51185, price17496⟩
  · unfold CheckedAddress
    rw [target51186]
    exact ⟨move51186, price17482⟩
  · unfold CheckedAddress
    rw [target51187]
    exact ⟨move51187, price17494⟩

end Levine.RankThreeLowCharts.Chart255
