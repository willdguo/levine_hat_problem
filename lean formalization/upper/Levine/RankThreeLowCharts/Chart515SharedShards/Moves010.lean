import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80898 : moveTest 80898 = true := by kernel_check_true
private theorem target80898 : target (flat 80898) = 30924 := of_decide_eq_true (by kernel_check_true)

private theorem move80899 : moveTest 80899 = true := by kernel_check_true
private theorem target80899 : target (flat 80899) = 30895 := of_decide_eq_true (by kernel_check_true)

private theorem move80900 : moveTest 80900 = true := by kernel_check_true
private theorem target80900 : target (flat 80900) = 30919 := of_decide_eq_true (by kernel_check_true)

private theorem move80901 : moveTest 80901 = true := by kernel_check_true
private theorem target80901 : target (flat 80901) = 30936 := of_decide_eq_true (by kernel_check_true)

private theorem move80902 : moveTest 80902 = true := by kernel_check_true
private theorem target80902 : target (flat 80902) = 30935 := of_decide_eq_true (by kernel_check_true)

private theorem move80903 : moveTest 80903 = true := by kernel_check_true
private theorem target80903 : target (flat 80903) = 30935 := of_decide_eq_true (by kernel_check_true)

private theorem move80904 : moveTest 80904 = true := by kernel_check_true
private theorem target80904 : target (flat 80904) = 30903 := of_decide_eq_true (by kernel_check_true)

private theorem move80905 : moveTest 80905 = true := by kernel_check_true
private theorem target80905 : target (flat 80905) = 30901 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 80898 ≤ a) (hi : a < 80906) :
    CheckedAddress a := by
  have choice : a = 80898 ∨ a = 80899 ∨ a = 80900 ∨ a = 80901 ∨ a = 80902 ∨ a = 80903 ∨ a = 80904 ∨ a = 80905 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80898]
    exact ⟨move80898, price30924⟩
  · unfold CheckedAddress
    rw [target80899]
    exact ⟨move80899, price30895⟩
  · unfold CheckedAddress
    rw [target80900]
    exact ⟨move80900, price30919⟩
  · unfold CheckedAddress
    rw [target80901]
    exact ⟨move80901, price30936⟩
  · unfold CheckedAddress
    rw [target80902]
    exact ⟨move80902, price30935⟩
  · unfold CheckedAddress
    rw [target80903]
    exact ⟨move80903, price30935⟩
  · unfold CheckedAddress
    rw [target80904]
    exact ⟨move80904, price30903⟩
  · unfold CheckedAddress
    rw [target80905]
    exact ⟨move80905, price30901⟩

end Levine.RankThreeLowCharts.Chart515
