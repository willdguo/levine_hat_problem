import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29504 : moveTest 29504 = true := by kernel_check_true
private theorem target29504 : target (flat 29504) = 8471 := of_decide_eq_true (by kernel_check_true)

private theorem move29505 : moveTest 29505 = true := by kernel_check_true
private theorem target29505 : target (flat 29505) = 8467 := of_decide_eq_true (by kernel_check_true)

private theorem move29506 : moveTest 29506 = true := by kernel_check_true
private theorem target29506 : target (flat 29506) = 8456 := of_decide_eq_true (by kernel_check_true)

private theorem move29507 : moveTest 29507 = true := by kernel_check_true
private theorem target29507 : target (flat 29507) = 8444 := of_decide_eq_true (by kernel_check_true)

private theorem move29508 : moveTest 29508 = true := by kernel_check_true
private theorem target29508 : target (flat 29508) = 8485 := of_decide_eq_true (by kernel_check_true)

private theorem move29509 : moveTest 29509 = true := by kernel_check_true
private theorem target29509 : target (flat 29509) = 8478 := of_decide_eq_true (by kernel_check_true)

private theorem move29510 : moveTest 29510 = true := by kernel_check_true
private theorem target29510 : target (flat 29510) = 8464 := of_decide_eq_true (by kernel_check_true)

private theorem move29511 : moveTest 29511 = true := by kernel_check_true
private theorem target29511 : target (flat 29511) = 8460 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 29504 ≤ a) (hi : a < 29512) :
    CheckedAddress a := by
  have choice : a = 29504 ∨ a = 29505 ∨ a = 29506 ∨ a = 29507 ∨ a = 29508 ∨ a = 29509 ∨ a = 29510 ∨ a = 29511 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29504]
    exact ⟨move29504, price8471⟩
  · unfold CheckedAddress
    rw [target29505]
    exact ⟨move29505, price8467⟩
  · unfold CheckedAddress
    rw [target29506]
    exact ⟨move29506, price8456⟩
  · unfold CheckedAddress
    rw [target29507]
    exact ⟨move29507, price8444⟩
  · unfold CheckedAddress
    rw [target29508]
    exact ⟨move29508, price8485⟩
  · unfold CheckedAddress
    rw [target29509]
    exact ⟨move29509, price8478⟩
  · unfold CheckedAddress
    rw [target29510]
    exact ⟨move29510, price8464⟩
  · unfold CheckedAddress
    rw [target29511]
    exact ⟨move29511, price8460⟩

end Levine.RankThreeLowCharts.Chart81
