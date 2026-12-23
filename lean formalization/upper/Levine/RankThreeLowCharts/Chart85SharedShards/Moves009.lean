import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30919 : moveTest 30919 = true := by kernel_check_true
private theorem target30919 : target (flat 30919) = 9308 := of_decide_eq_true (by kernel_check_true)

private theorem move30920 : moveTest 30920 = true := by kernel_check_true
private theorem target30920 : target (flat 30920) = 9337 := of_decide_eq_true (by kernel_check_true)

private theorem move30921 : moveTest 30921 = true := by kernel_check_true
private theorem target30921 : target (flat 30921) = 9328 := of_decide_eq_true (by kernel_check_true)

private theorem move30922 : moveTest 30922 = true := by kernel_check_true
private theorem target30922 : target (flat 30922) = 9333 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 30919 ≤ a) (hi : a < 30923) :
    CheckedAddress a := by
  have choice : a = 30919 ∨ a = 30920 ∨ a = 30921 ∨ a = 30922 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30919]
    exact ⟨move30919, price9308⟩
  · unfold CheckedAddress
    rw [target30920]
    exact ⟨move30920, price9337⟩
  · unfold CheckedAddress
    rw [target30921]
    exact ⟨move30921, price9328⟩
  · unfold CheckedAddress
    rw [target30922]
    exact ⟨move30922, price9333⟩

end Levine.RankThreeLowCharts.Chart85
