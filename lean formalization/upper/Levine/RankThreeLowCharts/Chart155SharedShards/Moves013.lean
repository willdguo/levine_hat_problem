import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39679 : moveTest 39679 = true := by kernel_check_true
private theorem target39679 : target (flat 39679) = 12481 := of_decide_eq_true (by kernel_check_true)

private theorem move39680 : moveTest 39680 = true := by kernel_check_true
private theorem target39680 : target (flat 39680) = 12504 := of_decide_eq_true (by kernel_check_true)

private theorem move39681 : moveTest 39681 = true := by kernel_check_true
private theorem target39681 : target (flat 39681) = 12504 := of_decide_eq_true (by kernel_check_true)

private theorem move39682 : moveTest 39682 = true := by kernel_check_true
private theorem target39682 : target (flat 39682) = 12505 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 39679 ≤ a) (hi : a < 39683) :
    CheckedAddress a := by
  have choice : a = 39679 ∨ a = 39680 ∨ a = 39681 ∨ a = 39682 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39679]
    exact ⟨move39679, price12481⟩
  · unfold CheckedAddress
    rw [target39680]
    exact ⟨move39680, price12504⟩
  · unfold CheckedAddress
    rw [target39681]
    exact ⟨move39681, price12504⟩
  · unfold CheckedAddress
    rw [target39682]
    exact ⟨move39682, price12505⟩

end Levine.RankThreeLowCharts.Chart155
