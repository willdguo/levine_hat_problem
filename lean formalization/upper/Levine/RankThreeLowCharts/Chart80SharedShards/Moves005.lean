import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29434 : moveTest 29434 = true := by kernel_check_true
private theorem target29434 : target (flat 29434) = 8424 := of_decide_eq_true (by kernel_check_true)

private theorem move29435 : moveTest 29435 = true := by kernel_check_true
private theorem target29435 : target (flat 29435) = 8393 := of_decide_eq_true (by kernel_check_true)

private theorem move29436 : moveTest 29436 = true := by kernel_check_true
private theorem target29436 : target (flat 29436) = 8432 := of_decide_eq_true (by kernel_check_true)

private theorem move29437 : moveTest 29437 = true := by kernel_check_true
private theorem target29437 : target (flat 29437) = 8424 := of_decide_eq_true (by kernel_check_true)

private theorem move29438 : moveTest 29438 = true := by kernel_check_true
private theorem target29438 : target (flat 29438) = 8400 := of_decide_eq_true (by kernel_check_true)

private theorem move29439 : moveTest 29439 = true := by kernel_check_true
private theorem target29439 : target (flat 29439) = 8400 := of_decide_eq_true (by kernel_check_true)

private theorem move29440 : moveTest 29440 = true := by kernel_check_true
private theorem target29440 : target (flat 29440) = 8405 := of_decide_eq_true (by kernel_check_true)

private theorem move29441 : moveTest 29441 = true := by kernel_check_true
private theorem target29441 : target (flat 29441) = 8405 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 29434 ≤ a) (hi : a < 29442) :
    CheckedAddress a := by
  have choice : a = 29434 ∨ a = 29435 ∨ a = 29436 ∨ a = 29437 ∨ a = 29438 ∨ a = 29439 ∨ a = 29440 ∨ a = 29441 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29434]
    exact ⟨move29434, price8424⟩
  · unfold CheckedAddress
    rw [target29435]
    exact ⟨move29435, price8393⟩
  · unfold CheckedAddress
    rw [target29436]
    exact ⟨move29436, price8432⟩
  · unfold CheckedAddress
    rw [target29437]
    exact ⟨move29437, price8424⟩
  · unfold CheckedAddress
    rw [target29438]
    exact ⟨move29438, price8400⟩
  · unfold CheckedAddress
    rw [target29439]
    exact ⟨move29439, price8400⟩
  · unfold CheckedAddress
    rw [target29440]
    exact ⟨move29440, price8405⟩
  · unfold CheckedAddress
    rw [target29441]
    exact ⟨move29441, price8405⟩

end Levine.RankThreeLowCharts.Chart80
