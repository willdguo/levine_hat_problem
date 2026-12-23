import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101530 : moveTest 101530 = true := by kernel_check_true
private theorem target101530 : target (flat 101530) = 43833 := of_decide_eq_true (by kernel_check_true)

private theorem move101531 : moveTest 101531 = true := by kernel_check_true
private theorem target101531 : target (flat 101531) = 43833 := of_decide_eq_true (by kernel_check_true)

private theorem move101532 : moveTest 101532 = true := by kernel_check_true
private theorem target101532 : target (flat 101532) = 43827 := of_decide_eq_true (by kernel_check_true)

private theorem move101533 : moveTest 101533 = true := by kernel_check_true
private theorem target101533 : target (flat 101533) = 43827 := of_decide_eq_true (by kernel_check_true)

private theorem move101534 : moveTest 101534 = true := by kernel_check_true
private theorem target101534 : target (flat 101534) = 43814 := of_decide_eq_true (by kernel_check_true)

private theorem move101535 : moveTest 101535 = true := by kernel_check_true
private theorem target101535 : target (flat 101535) = 43814 := of_decide_eq_true (by kernel_check_true)

private theorem move101536 : moveTest 101536 = true := by kernel_check_true
private theorem target101536 : target (flat 101536) = 43811 := of_decide_eq_true (by kernel_check_true)

private theorem move101537 : moveTest 101537 = true := by kernel_check_true
private theorem target101537 : target (flat 101537) = 43813 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 101530 ≤ a) (hi : a < 101538) :
    CheckedAddress a := by
  have choice : a = 101530 ∨ a = 101531 ∨ a = 101532 ∨ a = 101533 ∨ a = 101534 ∨ a = 101535 ∨ a = 101536 ∨ a = 101537 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101530]
    exact ⟨move101530, price43833⟩
  · unfold CheckedAddress
    rw [target101531]
    exact ⟨move101531, price43833⟩
  · unfold CheckedAddress
    rw [target101532]
    exact ⟨move101532, price43827⟩
  · unfold CheckedAddress
    rw [target101533]
    exact ⟨move101533, price43827⟩
  · unfold CheckedAddress
    rw [target101534]
    exact ⟨move101534, price43814⟩
  · unfold CheckedAddress
    rw [target101535]
    exact ⟨move101535, price43814⟩
  · unfold CheckedAddress
    rw [target101536]
    exact ⟨move101536, price43811⟩
  · unfold CheckedAddress
    rw [target101537]
    exact ⟨move101537, price43813⟩

end Levine.RankThreeLowCharts.Chart918
