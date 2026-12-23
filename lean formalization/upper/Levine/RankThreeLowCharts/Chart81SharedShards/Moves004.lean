import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29528 : moveTest 29528 = true := by kernel_check_true
private theorem target29528 : target (flat 29528) = 8438 := of_decide_eq_true (by kernel_check_true)

private theorem move29529 : moveTest 29529 = true := by kernel_check_true
private theorem target29529 : target (flat 29529) = 8472 := of_decide_eq_true (by kernel_check_true)

private theorem move29530 : moveTest 29530 = true := by kernel_check_true
private theorem target29530 : target (flat 29530) = 8436 := of_decide_eq_true (by kernel_check_true)

private theorem move29531 : moveTest 29531 = true := by kernel_check_true
private theorem target29531 : target (flat 29531) = 8434 := of_decide_eq_true (by kernel_check_true)

private theorem move29532 : moveTest 29532 = true := by kernel_check_true
private theorem target29532 : target (flat 29532) = 8448 := of_decide_eq_true (by kernel_check_true)

private theorem move29533 : moveTest 29533 = true := by kernel_check_true
private theorem target29533 : target (flat 29533) = 8458 := of_decide_eq_true (by kernel_check_true)

private theorem move29534 : moveTest 29534 = true := by kernel_check_true
private theorem target29534 : target (flat 29534) = 8446 := of_decide_eq_true (by kernel_check_true)

private theorem move29535 : moveTest 29535 = true := by kernel_check_true
private theorem target29535 : target (flat 29535) = 8486 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 29528 ≤ a) (hi : a < 29536) :
    CheckedAddress a := by
  have choice : a = 29528 ∨ a = 29529 ∨ a = 29530 ∨ a = 29531 ∨ a = 29532 ∨ a = 29533 ∨ a = 29534 ∨ a = 29535 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29528]
    exact ⟨move29528, price8438⟩
  · unfold CheckedAddress
    rw [target29529]
    exact ⟨move29529, price8472⟩
  · unfold CheckedAddress
    rw [target29530]
    exact ⟨move29530, price8436⟩
  · unfold CheckedAddress
    rw [target29531]
    exact ⟨move29531, price8434⟩
  · unfold CheckedAddress
    rw [target29532]
    exact ⟨move29532, price8448⟩
  · unfold CheckedAddress
    rw [target29533]
    exact ⟨move29533, price8458⟩
  · unfold CheckedAddress
    rw [target29534]
    exact ⟨move29534, price8446⟩
  · unfold CheckedAddress
    rw [target29535]
    exact ⟨move29535, price8486⟩

end Levine.RankThreeLowCharts.Chart81
