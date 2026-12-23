import Levine.RankThreeLowCharts.Chart588SharedShards.Input
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86073 : moveTest 86073 = true := by kernel_check_true
private theorem target86073 : target (flat 86073) = 34729 := of_decide_eq_true (by kernel_check_true)

private theorem move86074 : moveTest 86074 = true := by kernel_check_true
private theorem target86074 : target (flat 86074) = 34720 := of_decide_eq_true (by kernel_check_true)

private theorem move86075 : moveTest 86075 = true := by kernel_check_true
private theorem target86075 : target (flat 86075) = 34730 := of_decide_eq_true (by kernel_check_true)

private theorem move86076 : moveTest 86076 = true := by kernel_check_true
private theorem target86076 : target (flat 86076) = 34722 := of_decide_eq_true (by kernel_check_true)

private theorem move86077 : moveTest 86077 = true := by kernel_check_true
private theorem target86077 : target (flat 86077) = 34731 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 86073 ≤ a) (hi : a < 86078) :
    CheckedAddress a := by
  have choice : a = 86073 ∨ a = 86074 ∨ a = 86075 ∨ a = 86076 ∨ a = 86077 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86073]
    exact ⟨move86073, price34729⟩
  · unfold CheckedAddress
    rw [target86074]
    exact ⟨move86074, price34720⟩
  · unfold CheckedAddress
    rw [target86075]
    exact ⟨move86075, price34730⟩
  · unfold CheckedAddress
    rw [target86076]
    exact ⟨move86076, price34722⟩
  · unfold CheckedAddress
    rw [target86077]
    exact ⟨move86077, price34731⟩

end Levine.RankThreeLowCharts.Chart588
