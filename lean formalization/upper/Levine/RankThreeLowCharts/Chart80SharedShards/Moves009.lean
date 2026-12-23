import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29466 : moveTest 29466 = true := by kernel_check_true
private theorem target29466 : target (flat 29466) = 8391 := of_decide_eq_true (by kernel_check_true)

private theorem move29467 : moveTest 29467 = true := by kernel_check_true
private theorem target29467 : target (flat 29467) = 8430 := of_decide_eq_true (by kernel_check_true)

private theorem move29468 : moveTest 29468 = true := by kernel_check_true
private theorem target29468 : target (flat 29468) = 8392 := of_decide_eq_true (by kernel_check_true)

private theorem move29469 : moveTest 29469 = true := by kernel_check_true
private theorem target29469 : target (flat 29469) = 8431 := of_decide_eq_true (by kernel_check_true)

private theorem move29470 : moveTest 29470 = true := by kernel_check_true
private theorem target29470 : target (flat 29470) = 8423 := of_decide_eq_true (by kernel_check_true)

private theorem move29471 : moveTest 29471 = true := by kernel_check_true
private theorem target29471 : target (flat 29471) = 8392 := of_decide_eq_true (by kernel_check_true)

private theorem move29472 : moveTest 29472 = true := by kernel_check_true
private theorem target29472 : target (flat 29472) = 8431 := of_decide_eq_true (by kernel_check_true)

private theorem move29473 : moveTest 29473 = true := by kernel_check_true
private theorem target29473 : target (flat 29473) = 8423 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 29466 ≤ a) (hi : a < 29474) :
    CheckedAddress a := by
  have choice : a = 29466 ∨ a = 29467 ∨ a = 29468 ∨ a = 29469 ∨ a = 29470 ∨ a = 29471 ∨ a = 29472 ∨ a = 29473 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29466]
    exact ⟨move29466, price8391⟩
  · unfold CheckedAddress
    rw [target29467]
    exact ⟨move29467, price8430⟩
  · unfold CheckedAddress
    rw [target29468]
    exact ⟨move29468, price8392⟩
  · unfold CheckedAddress
    rw [target29469]
    exact ⟨move29469, price8431⟩
  · unfold CheckedAddress
    rw [target29470]
    exact ⟨move29470, price8423⟩
  · unfold CheckedAddress
    rw [target29471]
    exact ⟨move29471, price8392⟩
  · unfold CheckedAddress
    rw [target29472]
    exact ⟨move29472, price8431⟩
  · unfold CheckedAddress
    rw [target29473]
    exact ⟨move29473, price8423⟩

end Levine.RankThreeLowCharts.Chart80
