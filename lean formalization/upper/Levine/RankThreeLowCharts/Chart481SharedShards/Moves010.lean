import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77265 : moveTest 77265 = true := by kernel_check_true
private theorem target77265 : target (flat 77265) = 29440 := of_decide_eq_true (by kernel_check_true)

private theorem move77266 : moveTest 77266 = true := by kernel_check_true
private theorem target77266 : target (flat 77266) = 29460 := of_decide_eq_true (by kernel_check_true)

private theorem move77267 : moveTest 77267 = true := by kernel_check_true
private theorem target77267 : target (flat 77267) = 29430 := of_decide_eq_true (by kernel_check_true)

private theorem move77268 : moveTest 77268 = true := by kernel_check_true
private theorem target77268 : target (flat 77268) = 29475 := of_decide_eq_true (by kernel_check_true)

private theorem move77269 : moveTest 77269 = true := by kernel_check_true
private theorem target77269 : target (flat 77269) = 29463 := of_decide_eq_true (by kernel_check_true)

private theorem move77270 : moveTest 77270 = true := by kernel_check_true
private theorem target77270 : target (flat 77270) = 29461 := of_decide_eq_true (by kernel_check_true)

private theorem move77271 : moveTest 77271 = true := by kernel_check_true
private theorem target77271 : target (flat 77271) = 29463 := of_decide_eq_true (by kernel_check_true)

private theorem move77272 : moveTest 77272 = true := by kernel_check_true
private theorem target77272 : target (flat 77272) = 29430 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 77265 ≤ a) (hi : a < 77273) :
    CheckedAddress a := by
  have choice : a = 77265 ∨ a = 77266 ∨ a = 77267 ∨ a = 77268 ∨ a = 77269 ∨ a = 77270 ∨ a = 77271 ∨ a = 77272 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77265]
    exact ⟨move77265, price29440⟩
  · unfold CheckedAddress
    rw [target77266]
    exact ⟨move77266, price29460⟩
  · unfold CheckedAddress
    rw [target77267]
    exact ⟨move77267, price29430⟩
  · unfold CheckedAddress
    rw [target77268]
    exact ⟨move77268, price29475⟩
  · unfold CheckedAddress
    rw [target77269]
    exact ⟨move77269, price29463⟩
  · unfold CheckedAddress
    rw [target77270]
    exact ⟨move77270, price29461⟩
  · unfold CheckedAddress
    rw [target77271]
    exact ⟨move77271, price29463⟩
  · unfold CheckedAddress
    rw [target77272]
    exact ⟨move77272, price29430⟩

end Levine.RankThreeLowCharts.Chart481
