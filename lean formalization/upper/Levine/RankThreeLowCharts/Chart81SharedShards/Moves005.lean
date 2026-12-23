import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29536 : moveTest 29536 = true := by kernel_check_true
private theorem target29536 : target (flat 29536) = 8469 := of_decide_eq_true (by kernel_check_true)

private theorem move29537 : moveTest 29537 = true := by kernel_check_true
private theorem target29537 : target (flat 29537) = 8457 := of_decide_eq_true (by kernel_check_true)

private theorem move29538 : moveTest 29538 = true := by kernel_check_true
private theorem target29538 : target (flat 29538) = 8445 := of_decide_eq_true (by kernel_check_true)

private theorem move29539 : moveTest 29539 = true := by kernel_check_true
private theorem target29539 : target (flat 29539) = 8479 := of_decide_eq_true (by kernel_check_true)

private theorem move29540 : moveTest 29540 = true := by kernel_check_true
private theorem target29540 : target (flat 29540) = 8454 := of_decide_eq_true (by kernel_check_true)

private theorem move29541 : moveTest 29541 = true := by kernel_check_true
private theorem target29541 : target (flat 29541) = 8442 := of_decide_eq_true (by kernel_check_true)

private theorem move29542 : moveTest 29542 = true := by kernel_check_true
private theorem target29542 : target (flat 29542) = 8483 := of_decide_eq_true (by kernel_check_true)

private theorem move29543 : moveTest 29543 = true := by kernel_check_true
private theorem target29543 : target (flat 29543) = 8476 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 29536 ≤ a) (hi : a < 29544) :
    CheckedAddress a := by
  have choice : a = 29536 ∨ a = 29537 ∨ a = 29538 ∨ a = 29539 ∨ a = 29540 ∨ a = 29541 ∨ a = 29542 ∨ a = 29543 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29536]
    exact ⟨move29536, price8469⟩
  · unfold CheckedAddress
    rw [target29537]
    exact ⟨move29537, price8457⟩
  · unfold CheckedAddress
    rw [target29538]
    exact ⟨move29538, price8445⟩
  · unfold CheckedAddress
    rw [target29539]
    exact ⟨move29539, price8479⟩
  · unfold CheckedAddress
    rw [target29540]
    exact ⟨move29540, price8454⟩
  · unfold CheckedAddress
    rw [target29541]
    exact ⟨move29541, price8442⟩
  · unfold CheckedAddress
    rw [target29542]
    exact ⟨move29542, price8483⟩
  · unfold CheckedAddress
    rw [target29543]
    exact ⟨move29543, price8476⟩

end Levine.RankThreeLowCharts.Chart81
