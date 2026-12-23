import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29512 : moveTest 29512 = true := by kernel_check_true
private theorem target29512 : target (flat 29512) = 8451 := of_decide_eq_true (by kernel_check_true)

private theorem move29513 : moveTest 29513 = true := by kernel_check_true
private theorem target29513 : target (flat 29513) = 8439 := of_decide_eq_true (by kernel_check_true)

private theorem move29514 : moveTest 29514 = true := by kernel_check_true
private theorem target29514 : target (flat 29514) = 8480 := of_decide_eq_true (by kernel_check_true)

private theorem move29515 : moveTest 29515 = true := by kernel_check_true
private theorem target29515 : target (flat 29515) = 8473 := of_decide_eq_true (by kernel_check_true)

private theorem move29516 : moveTest 29516 = true := by kernel_check_true
private theorem target29516 : target (flat 29516) = 8470 := of_decide_eq_true (by kernel_check_true)

private theorem move29517 : moveTest 29517 = true := by kernel_check_true
private theorem target29517 : target (flat 29517) = 8466 := of_decide_eq_true (by kernel_check_true)

private theorem move29518 : moveTest 29518 = true := by kernel_check_true
private theorem target29518 : target (flat 29518) = 8455 := of_decide_eq_true (by kernel_check_true)

private theorem move29519 : moveTest 29519 = true := by kernel_check_true
private theorem target29519 : target (flat 29519) = 8443 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 29512 ≤ a) (hi : a < 29520) :
    CheckedAddress a := by
  have choice : a = 29512 ∨ a = 29513 ∨ a = 29514 ∨ a = 29515 ∨ a = 29516 ∨ a = 29517 ∨ a = 29518 ∨ a = 29519 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29512]
    exact ⟨move29512, price8451⟩
  · unfold CheckedAddress
    rw [target29513]
    exact ⟨move29513, price8439⟩
  · unfold CheckedAddress
    rw [target29514]
    exact ⟨move29514, price8480⟩
  · unfold CheckedAddress
    rw [target29515]
    exact ⟨move29515, price8473⟩
  · unfold CheckedAddress
    rw [target29516]
    exact ⟨move29516, price8470⟩
  · unfold CheckedAddress
    rw [target29517]
    exact ⟨move29517, price8466⟩
  · unfold CheckedAddress
    rw [target29518]
    exact ⟨move29518, price8455⟩
  · unfold CheckedAddress
    rw [target29519]
    exact ⟨move29519, price8443⟩

end Levine.RankThreeLowCharts.Chart81
