import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29410 : moveTest 29410 = true := by kernel_check_true
private theorem target29410 : target (flat 29410) = 8425 := of_decide_eq_true (by kernel_check_true)

private theorem move29411 : moveTest 29411 = true := by kernel_check_true
private theorem target29411 : target (flat 29411) = 8394 := of_decide_eq_true (by kernel_check_true)

private theorem move29412 : moveTest 29412 = true := by kernel_check_true
private theorem target29412 : target (flat 29412) = 8433 := of_decide_eq_true (by kernel_check_true)

private theorem move29413 : moveTest 29413 = true := by kernel_check_true
private theorem target29413 : target (flat 29413) = 8425 := of_decide_eq_true (by kernel_check_true)

private theorem move29414 : moveTest 29414 = true := by kernel_check_true
private theorem target29414 : target (flat 29414) = 8401 := of_decide_eq_true (by kernel_check_true)

private theorem move29415 : moveTest 29415 = true := by kernel_check_true
private theorem target29415 : target (flat 29415) = 8401 := of_decide_eq_true (by kernel_check_true)

private theorem move29416 : moveTest 29416 = true := by kernel_check_true
private theorem target29416 : target (flat 29416) = 8406 := of_decide_eq_true (by kernel_check_true)

private theorem move29417 : moveTest 29417 = true := by kernel_check_true
private theorem target29417 : target (flat 29417) = 8406 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 29410 ≤ a) (hi : a < 29418) :
    CheckedAddress a := by
  have choice : a = 29410 ∨ a = 29411 ∨ a = 29412 ∨ a = 29413 ∨ a = 29414 ∨ a = 29415 ∨ a = 29416 ∨ a = 29417 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29410]
    exact ⟨move29410, price8425⟩
  · unfold CheckedAddress
    rw [target29411]
    exact ⟨move29411, price8394⟩
  · unfold CheckedAddress
    rw [target29412]
    exact ⟨move29412, price8433⟩
  · unfold CheckedAddress
    rw [target29413]
    exact ⟨move29413, price8425⟩
  · unfold CheckedAddress
    rw [target29414]
    exact ⟨move29414, price8401⟩
  · unfold CheckedAddress
    rw [target29415]
    exact ⟨move29415, price8401⟩
  · unfold CheckedAddress
    rw [target29416]
    exact ⟨move29416, price8406⟩
  · unfold CheckedAddress
    rw [target29417]
    exact ⟨move29417, price8406⟩

end Levine.RankThreeLowCharts.Chart80
