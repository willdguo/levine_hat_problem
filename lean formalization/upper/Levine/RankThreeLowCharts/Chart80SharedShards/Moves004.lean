import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29426 : moveTest 29426 = true := by kernel_check_true
private theorem target29426 : target (flat 29426) = 8415 := of_decide_eq_true (by kernel_check_true)

private theorem move29427 : moveTest 29427 = true := by kernel_check_true
private theorem target29427 : target (flat 29427) = 8388 := of_decide_eq_true (by kernel_check_true)

private theorem move29428 : moveTest 29428 = true := by kernel_check_true
private theorem target29428 : target (flat 29428) = 8427 := of_decide_eq_true (by kernel_check_true)

private theorem move29429 : moveTest 29429 = true := by kernel_check_true
private theorem target29429 : target (flat 29429) = 8415 := of_decide_eq_true (by kernel_check_true)

private theorem move29430 : moveTest 29430 = true := by kernel_check_true
private theorem target29430 : target (flat 29430) = 8418 := of_decide_eq_true (by kernel_check_true)

private theorem move29431 : moveTest 29431 = true := by kernel_check_true
private theorem target29431 : target (flat 29431) = 8418 := of_decide_eq_true (by kernel_check_true)

private theorem move29432 : moveTest 29432 = true := by kernel_check_true
private theorem target29432 : target (flat 29432) = 8393 := of_decide_eq_true (by kernel_check_true)

private theorem move29433 : moveTest 29433 = true := by kernel_check_true
private theorem target29433 : target (flat 29433) = 8432 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 29426 ≤ a) (hi : a < 29434) :
    CheckedAddress a := by
  have choice : a = 29426 ∨ a = 29427 ∨ a = 29428 ∨ a = 29429 ∨ a = 29430 ∨ a = 29431 ∨ a = 29432 ∨ a = 29433 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29426]
    exact ⟨move29426, price8415⟩
  · unfold CheckedAddress
    rw [target29427]
    exact ⟨move29427, price8388⟩
  · unfold CheckedAddress
    rw [target29428]
    exact ⟨move29428, price8427⟩
  · unfold CheckedAddress
    rw [target29429]
    exact ⟨move29429, price8415⟩
  · unfold CheckedAddress
    rw [target29430]
    exact ⟨move29430, price8418⟩
  · unfold CheckedAddress
    rw [target29431]
    exact ⟨move29431, price8418⟩
  · unfold CheckedAddress
    rw [target29432]
    exact ⟨move29432, price8393⟩
  · unfold CheckedAddress
    rw [target29433]
    exact ⟨move29433, price8432⟩

end Levine.RankThreeLowCharts.Chart80
