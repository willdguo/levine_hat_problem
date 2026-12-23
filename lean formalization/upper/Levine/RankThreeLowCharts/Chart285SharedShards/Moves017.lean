import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57463 : moveTest 57463 = true := by kernel_check_true
private theorem target57463 : target (flat 57463) = 19011 := of_decide_eq_true (by kernel_check_true)

private theorem move57464 : moveTest 57464 = true := by kernel_check_true
private theorem target57464 : target (flat 57464) = 19024 := of_decide_eq_true (by kernel_check_true)

private theorem move57465 : moveTest 57465 = true := by kernel_check_true
private theorem target57465 : target (flat 57465) = 19011 := of_decide_eq_true (by kernel_check_true)

private theorem move57466 : moveTest 57466 = true := by kernel_check_true
private theorem target57466 : target (flat 57466) = 19024 := of_decide_eq_true (by kernel_check_true)

private theorem move57467 : moveTest 57467 = true := by kernel_check_true
private theorem target57467 : target (flat 57467) = 19019 := of_decide_eq_true (by kernel_check_true)

private theorem move57468 : moveTest 57468 = true := by kernel_check_true
private theorem target57468 : target (flat 57468) = 19019 := of_decide_eq_true (by kernel_check_true)

private theorem move57469 : moveTest 57469 = true := by kernel_check_true
private theorem target57469 : target (flat 57469) = 19011 := of_decide_eq_true (by kernel_check_true)

private theorem move57470 : moveTest 57470 = true := by kernel_check_true
private theorem target57470 : target (flat 57470) = 19011 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 57463 ≤ a) (hi : a < 57471) :
    CheckedAddress a := by
  have choice : a = 57463 ∨ a = 57464 ∨ a = 57465 ∨ a = 57466 ∨ a = 57467 ∨ a = 57468 ∨ a = 57469 ∨ a = 57470 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57463]
    exact ⟨move57463, price19011⟩
  · unfold CheckedAddress
    rw [target57464]
    exact ⟨move57464, price19024⟩
  · unfold CheckedAddress
    rw [target57465]
    exact ⟨move57465, price19011⟩
  · unfold CheckedAddress
    rw [target57466]
    exact ⟨move57466, price19024⟩
  · unfold CheckedAddress
    rw [target57467]
    exact ⟨move57467, price19019⟩
  · unfold CheckedAddress
    rw [target57468]
    exact ⟨move57468, price19019⟩
  · unfold CheckedAddress
    rw [target57469]
    exact ⟨move57469, price19011⟩
  · unfold CheckedAddress
    rw [target57470]
    exact ⟨move57470, price19011⟩

end Levine.RankThreeLowCharts.Chart285
