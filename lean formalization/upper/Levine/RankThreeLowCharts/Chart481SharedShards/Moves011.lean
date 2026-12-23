import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices025
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77273 : moveTest 77273 = true := by kernel_check_true
private theorem target77273 : target (flat 77273) = 29464 := of_decide_eq_true (by kernel_check_true)

private theorem move77274 : moveTest 77274 = true := by kernel_check_true
private theorem target77274 : target (flat 77274) = 29428 := of_decide_eq_true (by kernel_check_true)

private theorem move77275 : moveTest 77275 = true := by kernel_check_true
private theorem target77275 : target (flat 77275) = 29462 := of_decide_eq_true (by kernel_check_true)

private theorem move77276 : moveTest 77276 = true := by kernel_check_true
private theorem target77276 : target (flat 77276) = 29461 := of_decide_eq_true (by kernel_check_true)

private theorem move77277 : moveTest 77277 = true := by kernel_check_true
private theorem target77277 : target (flat 77277) = 29475 := of_decide_eq_true (by kernel_check_true)

private theorem move77278 : moveTest 77278 = true := by kernel_check_true
private theorem target77278 : target (flat 77278) = 29473 := of_decide_eq_true (by kernel_check_true)

private theorem move77279 : moveTest 77279 = true := by kernel_check_true
private theorem target77279 : target (flat 77279) = 29460 := of_decide_eq_true (by kernel_check_true)

private theorem move77280 : moveTest 77280 = true := by kernel_check_true
private theorem target77280 : target (flat 77280) = 29456 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 77273 ≤ a) (hi : a < 77281) :
    CheckedAddress a := by
  have choice : a = 77273 ∨ a = 77274 ∨ a = 77275 ∨ a = 77276 ∨ a = 77277 ∨ a = 77278 ∨ a = 77279 ∨ a = 77280 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77273]
    exact ⟨move77273, price29464⟩
  · unfold CheckedAddress
    rw [target77274]
    exact ⟨move77274, price29428⟩
  · unfold CheckedAddress
    rw [target77275]
    exact ⟨move77275, price29462⟩
  · unfold CheckedAddress
    rw [target77276]
    exact ⟨move77276, price29461⟩
  · unfold CheckedAddress
    rw [target77277]
    exact ⟨move77277, price29475⟩
  · unfold CheckedAddress
    rw [target77278]
    exact ⟨move77278, price29473⟩
  · unfold CheckedAddress
    rw [target77279]
    exact ⟨move77279, price29460⟩
  · unfold CheckedAddress
    rw [target77280]
    exact ⟨move77280, price29456⟩

end Levine.RankThreeLowCharts.Chart481
