import Levine.RankThreeLowCharts.Chart1051SharedShards.Input
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move108319 : moveTest 108319 = true := by kernel_check_true
private theorem target108319 : target (flat 108319) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108320 : moveTest 108320 = true := by kernel_check_true
private theorem target108320 : target (flat 108320) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108321 : moveTest 108321 = true := by kernel_check_true
private theorem target108321 : target (flat 108321) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108322 : moveTest 108322 = true := by kernel_check_true
private theorem target108322 : target (flat 108322) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108323 : moveTest 108323 = true := by kernel_check_true
private theorem target108323 : target (flat 108323) = 45471 := of_decide_eq_true (by kernel_check_true)

private theorem move108324 : moveTest 108324 = true := by kernel_check_true
private theorem target108324 : target (flat 108324) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108325 : moveTest 108325 = true := by kernel_check_true
private theorem target108325 : target (flat 108325) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108326 : moveTest 108326 = true := by kernel_check_true
private theorem target108326 : target (flat 108326) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108327 : moveTest 108327 = true := by kernel_check_true
private theorem target108327 : target (flat 108327) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108328 : moveTest 108328 = true := by kernel_check_true
private theorem target108328 : target (flat 108328) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108329 : moveTest 108329 = true := by kernel_check_true
private theorem target108329 : target (flat 108329) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108330 : moveTest 108330 = true := by kernel_check_true
private theorem target108330 : target (flat 108330) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108331 : moveTest 108331 = true := by kernel_check_true
private theorem target108331 : target (flat 108331) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108332 : moveTest 108332 = true := by kernel_check_true
private theorem target108332 : target (flat 108332) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108333 : moveTest 108333 = true := by kernel_check_true
private theorem target108333 : target (flat 108333) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108334 : moveTest 108334 = true := by kernel_check_true
private theorem target108334 : target (flat 108334) = 45475 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 108319 ≤ a) (hi : a < 108335) :
    CheckedAddress a := by
  have choice : a = 108319 ∨ a = 108320 ∨ a = 108321 ∨ a = 108322 ∨ a = 108323 ∨ a = 108324 ∨ a = 108325 ∨ a = 108326 ∨ a = 108327 ∨ a = 108328 ∨ a = 108329 ∨ a = 108330 ∨ a = 108331 ∨ a = 108332 ∨ a = 108333 ∨ a = 108334 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108319]
    exact ⟨move108319, price45486⟩
  · unfold CheckedAddress
    rw [target108320]
    exact ⟨move108320, price45464⟩
  · unfold CheckedAddress
    rw [target108321]
    exact ⟨move108321, price45472⟩
  · unfold CheckedAddress
    rw [target108322]
    exact ⟨move108322, price45456⟩
  · unfold CheckedAddress
    rw [target108323]
    exact ⟨move108323, price45471⟩
  · unfold CheckedAddress
    rw [target108324]
    exact ⟨move108324, price45486⟩
  · unfold CheckedAddress
    rw [target108325]
    exact ⟨move108325, price45474⟩
  · unfold CheckedAddress
    rw [target108326]
    exact ⟨move108326, price45455⟩
  · unfold CheckedAddress
    rw [target108327]
    exact ⟨move108327, price45472⟩
  · unfold CheckedAddress
    rw [target108328]
    exact ⟨move108328, price45468⟩
  · unfold CheckedAddress
    rw [target108329]
    exact ⟨move108329, price45502⟩
  · unfold CheckedAddress
    rw [target108330]
    exact ⟨move108330, price45475⟩
  · unfold CheckedAddress
    rw [target108331]
    exact ⟨move108331, price45488⟩
  · unfold CheckedAddress
    rw [target108332]
    exact ⟨move108332, price45502⟩
  · unfold CheckedAddress
    rw [target108333]
    exact ⟨move108333, price45488⟩
  · unfold CheckedAddress
    rw [target108334]
    exact ⟨move108334, price45475⟩

end Levine.RankThreeLowCharts.Chart1051
