import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62318 : moveTest 62318 = true := by kernel_check_true
private theorem target62318 : target (flat 62318) = 21105 := of_decide_eq_true (by kernel_check_true)

private theorem move62319 : moveTest 62319 = true := by kernel_check_true
private theorem target62319 : target (flat 62319) = 21122 := of_decide_eq_true (by kernel_check_true)

private theorem move62320 : moveTest 62320 = true := by kernel_check_true
private theorem target62320 : target (flat 62320) = 21120 := of_decide_eq_true (by kernel_check_true)

private theorem move62321 : moveTest 62321 = true := by kernel_check_true
private theorem target62321 : target (flat 62321) = 21120 := of_decide_eq_true (by kernel_check_true)

private theorem move62322 : moveTest 62322 = true := by kernel_check_true
private theorem target62322 : target (flat 62322) = 21095 := of_decide_eq_true (by kernel_check_true)

private theorem move62323 : moveTest 62323 = true := by kernel_check_true
private theorem target62323 : target (flat 62323) = 21095 := of_decide_eq_true (by kernel_check_true)

private theorem move62324 : moveTest 62324 = true := by kernel_check_true
private theorem target62324 : target (flat 62324) = 21114 := of_decide_eq_true (by kernel_check_true)

private theorem move62325 : moveTest 62325 = true := by kernel_check_true
private theorem target62325 : target (flat 62325) = 21114 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 62318 ≤ a) (hi : a < 62326) :
    CheckedAddress a := by
  have choice : a = 62318 ∨ a = 62319 ∨ a = 62320 ∨ a = 62321 ∨ a = 62322 ∨ a = 62323 ∨ a = 62324 ∨ a = 62325 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62318]
    exact ⟨move62318, price21105⟩
  · unfold CheckedAddress
    rw [target62319]
    exact ⟨move62319, price21122⟩
  · unfold CheckedAddress
    rw [target62320]
    exact ⟨move62320, price21120⟩
  · unfold CheckedAddress
    rw [target62321]
    exact ⟨move62321, price21120⟩
  · unfold CheckedAddress
    rw [target62322]
    exact ⟨move62322, price21095⟩
  · unfold CheckedAddress
    rw [target62323]
    exact ⟨move62323, price21095⟩
  · unfold CheckedAddress
    rw [target62324]
    exact ⟨move62324, price21114⟩
  · unfold CheckedAddress
    rw [target62325]
    exact ⟨move62325, price21114⟩

end Levine.RankThreeLowCharts.Chart349
