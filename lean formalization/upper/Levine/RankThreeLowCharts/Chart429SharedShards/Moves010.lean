import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68827 : moveTest 68827 = true := by kernel_check_true
private theorem target68827 : target (flat 68827) = 24189 := of_decide_eq_true (by kernel_check_true)

private theorem move68828 : moveTest 68828 = true := by kernel_check_true
private theorem target68828 : target (flat 68828) = 24164 := of_decide_eq_true (by kernel_check_true)

private theorem move68829 : moveTest 68829 = true := by kernel_check_true
private theorem target68829 : target (flat 68829) = 24163 := of_decide_eq_true (by kernel_check_true)

private theorem move68830 : moveTest 68830 = true := by kernel_check_true
private theorem target68830 : target (flat 68830) = 24193 := of_decide_eq_true (by kernel_check_true)

private theorem move68831 : moveTest 68831 = true := by kernel_check_true
private theorem target68831 : target (flat 68831) = 24130 := of_decide_eq_true (by kernel_check_true)

private theorem move68832 : moveTest 68832 = true := by kernel_check_true
private theorem target68832 : target (flat 68832) = 24177 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 68827 ≤ a) (hi : a < 68833) :
    CheckedAddress a := by
  have choice : a = 68827 ∨ a = 68828 ∨ a = 68829 ∨ a = 68830 ∨ a = 68831 ∨ a = 68832 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68827]
    exact ⟨move68827, price24189⟩
  · unfold CheckedAddress
    rw [target68828]
    exact ⟨move68828, price24164⟩
  · unfold CheckedAddress
    rw [target68829]
    exact ⟨move68829, price24163⟩
  · unfold CheckedAddress
    rw [target68830]
    exact ⟨move68830, price24193⟩
  · unfold CheckedAddress
    rw [target68831]
    exact ⟨move68831, price24130⟩
  · unfold CheckedAddress
    rw [target68832]
    exact ⟨move68832, price24177⟩

end Levine.RankThreeLowCharts.Chart429
