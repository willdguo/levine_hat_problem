import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29474 : moveTest 29474 = true := by kernel_check_true
private theorem target29474 : target (flat 29474) = 8384 := of_decide_eq_true (by kernel_check_true)

private theorem move29475 : moveTest 29475 = true := by kernel_check_true
private theorem target29475 : target (flat 29475) = 8398 := of_decide_eq_true (by kernel_check_true)

private theorem move29476 : moveTest 29476 = true := by kernel_check_true
private theorem target29476 : target (flat 29476) = 8396 := of_decide_eq_true (by kernel_check_true)

private theorem move29477 : moveTest 29477 = true := by kernel_check_true
private theorem target29477 : target (flat 29477) = 8384 := of_decide_eq_true (by kernel_check_true)

private theorem move29478 : moveTest 29478 = true := by kernel_check_true
private theorem target29478 : target (flat 29478) = 8398 := of_decide_eq_true (by kernel_check_true)

private theorem move29479 : moveTest 29479 = true := by kernel_check_true
private theorem target29479 : target (flat 29479) = 8396 := of_decide_eq_true (by kernel_check_true)

private theorem move29480 : moveTest 29480 = true := by kernel_check_true
private theorem target29480 : target (flat 29480) = 8402 := of_decide_eq_true (by kernel_check_true)

private theorem move29481 : moveTest 29481 = true := by kernel_check_true
private theorem target29481 : target (flat 29481) = 8402 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 29474 ≤ a) (hi : a < 29482) :
    CheckedAddress a := by
  have choice : a = 29474 ∨ a = 29475 ∨ a = 29476 ∨ a = 29477 ∨ a = 29478 ∨ a = 29479 ∨ a = 29480 ∨ a = 29481 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29474]
    exact ⟨move29474, price8384⟩
  · unfold CheckedAddress
    rw [target29475]
    exact ⟨move29475, price8398⟩
  · unfold CheckedAddress
    rw [target29476]
    exact ⟨move29476, price8396⟩
  · unfold CheckedAddress
    rw [target29477]
    exact ⟨move29477, price8384⟩
  · unfold CheckedAddress
    rw [target29478]
    exact ⟨move29478, price8398⟩
  · unfold CheckedAddress
    rw [target29479]
    exact ⟨move29479, price8396⟩
  · unfold CheckedAddress
    rw [target29480]
    exact ⟨move29480, price8402⟩
  · unfold CheckedAddress
    rw [target29481]
    exact ⟨move29481, price8402⟩

end Levine.RankThreeLowCharts.Chart80
