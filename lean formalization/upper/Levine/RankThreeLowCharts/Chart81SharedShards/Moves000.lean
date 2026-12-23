import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29496 : moveTest 29496 = true := by kernel_check_true
private theorem target29496 : target (flat 29496) = 8462 := of_decide_eq_true (by kernel_check_true)

private theorem move29497 : moveTest 29497 = true := by kernel_check_true
private theorem target29497 : target (flat 29497) = 8468 := of_decide_eq_true (by kernel_check_true)

private theorem move29498 : moveTest 29498 = true := by kernel_check_true
private theorem target29498 : target (flat 29498) = 8465 := of_decide_eq_true (by kernel_check_true)

private theorem move29499 : moveTest 29499 = true := by kernel_check_true
private theorem target29499 : target (flat 29499) = 8461 := of_decide_eq_true (by kernel_check_true)

private theorem move29500 : moveTest 29500 = true := by kernel_check_true
private theorem target29500 : target (flat 29500) = 8452 := of_decide_eq_true (by kernel_check_true)

private theorem move29501 : moveTest 29501 = true := by kernel_check_true
private theorem target29501 : target (flat 29501) = 8440 := of_decide_eq_true (by kernel_check_true)

private theorem move29502 : moveTest 29502 = true := by kernel_check_true
private theorem target29502 : target (flat 29502) = 8481 := of_decide_eq_true (by kernel_check_true)

private theorem move29503 : moveTest 29503 = true := by kernel_check_true
private theorem target29503 : target (flat 29503) = 8474 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 29496 ≤ a) (hi : a < 29504) :
    CheckedAddress a := by
  have choice : a = 29496 ∨ a = 29497 ∨ a = 29498 ∨ a = 29499 ∨ a = 29500 ∨ a = 29501 ∨ a = 29502 ∨ a = 29503 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29496]
    exact ⟨move29496, price8462⟩
  · unfold CheckedAddress
    rw [target29497]
    exact ⟨move29497, price8468⟩
  · unfold CheckedAddress
    rw [target29498]
    exact ⟨move29498, price8465⟩
  · unfold CheckedAddress
    rw [target29499]
    exact ⟨move29499, price8461⟩
  · unfold CheckedAddress
    rw [target29500]
    exact ⟨move29500, price8452⟩
  · unfold CheckedAddress
    rw [target29501]
    exact ⟨move29501, price8440⟩
  · unfold CheckedAddress
    rw [target29502]
    exact ⟨move29502, price8481⟩
  · unfold CheckedAddress
    rw [target29503]
    exact ⟨move29503, price8474⟩

end Levine.RankThreeLowCharts.Chart81
